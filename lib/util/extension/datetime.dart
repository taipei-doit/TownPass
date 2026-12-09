import 'package:intl/intl.dart';

final Map<String, DateFormat> _dateFormatCache = {};

/// Extension providing date formatting helpers for [DateTime].
extension TPDateTime on DateTime {
  /// Formats this [DateTime] using the specified [pattern].
  String format([String pattern = 'yyyy/MM/dd']) {
    final formatter =
        _dateFormatCache.putIfAbsent(pattern, () => DateFormat(pattern));
    return formatter.format(this);
  }
}
