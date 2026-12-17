// `CLAUDE.md`, `extras/split-ir-dump.md` and
// `docs/generated/tests/_meta/prompts/_common.md` use these pass names in
// their `-dump-ir-before` / `-dump-ir-after` examples. A pass name that does
// not exist dumps nothing and reports no error, so the examples go stale
// silently. If a pass here is renamed or removed, update those docs as well.

//TEST:SIMPLE(filecheck=CHECK): -target spirv-asm -entry computeMain -stage compute -dump-ir-before specializeModule -dump-ir-after specializeModule -dump-ir-before eliminateDeadCode -dump-ir-after eliminateDeadCode
// CHECK: ### BEFORE specializeModule:
// CHECK: ### AFTER specializeModule:
// CHECK: ### BEFORE eliminateDeadCode:
// CHECK: ### AFTER eliminateDeadCode:

RWStructuredBuffer<float> outputBuffer;

[numthreads(1, 1, 1)]
void computeMain(uint3 tid: SV_DispatchThreadID)
{
    outputBuffer[tid.x] = 1.0;
}
