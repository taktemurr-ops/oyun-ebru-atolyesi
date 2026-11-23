import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_ebru_atolyesi/oyun_ebru_atolyesi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(ebruAtolyesiConfig.title.length, 33);
    expect(ebruAtolyesiConfig.tagline.length, 33);
    for (final s in ebruAtolyesiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(ebruAtolyesiConfig.gameId, ebruAtolyesiId);
    expect(ebruAtolyesiRules.gameId, ebruAtolyesiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(ebruAtolyesiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: ebruAtolyesiId, optionalMechanics: ebruAtolyesiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(ebruAtolyesiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
