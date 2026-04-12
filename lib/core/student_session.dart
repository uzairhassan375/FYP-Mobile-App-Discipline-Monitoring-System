import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/student_user.dart';

const _prefsKey = 'hawk_eye_student_user';

class StudentSession {
  StudentSession._();

  static final StudentSession instance = StudentSession._();

  StudentUser? _user;

  StudentUser? get user => _user;

  bool get isSignedIn => _user != null;

  Future<void> restore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      _user = StudentUser.fromJson(map);
    } catch (_) {
      await prefs.remove(_prefsKey);
    }
  }

  Future<void> setUser(StudentUser user) async {
    _user = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode(user.toJson()));
  }

  Future<void> clear() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }
}
