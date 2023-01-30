From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Mon, 30 Jan 2023 03:13:47 +0000
Message-ID: <209536.c1407930145@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1407930145
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i cherry-picked this into https://github.com/milahu/nixpkgs/tree/flutter-engine/init and im getting `internal compiler error: Segmentation fault`
> 
> ```
> [ 74%] Building CXX object lib/Target/ARM/CMakeFiles/LLVMARMCodeGen.dir/ARMTargetObjectFile.cpp.o
> In file included from /build/llvm-src-15.0.6/llvm/lib/Target/Mips/MipsPostLegalizerCombiner.cpp:38:
> /build/llvm-src-15.0.6/llvm/build/lib/Target/Mips/MipsGenPostLegalizeGICombiner.inc:90:6: warning: 'bool {anonymous}::Mip>
>    90 | bool MipsGenPostLegalizerCombinerHelperRuleConfig::isRuleDisabled(unsigned RuleID) const {
>       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> [ 74%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/AMDGPUPromoteAlloca.cpp.o
> [ 75%] Building CXX object lib/Target/ARM/CMakeFiles/LLVMARMCodeGen.dir/ARMTargetTransformInfo.cpp.o
> In file included from /build/llvm-src-15.0.6/llvm/include/llvm/CodeGen/MachineOutliner.h:20,
>                  from /build/llvm-src-15.0.6/llvm/include/llvm/CodeGen/TargetInstrInfo.h:27,
>                  from /build/llvm-src-15.0.6/llvm/lib/Target/Mips/MipsInstrInfo.h:27,
>                  from /build/llvm-src-15.0.6/llvm/lib/Target/Mips/MipsSEInstrInfo.h:16,
>                  from /build/llvm-src-15.0.6/llvm/lib/Target/Mips/MipsSEInstrInfo.cpp:13:
> /build/llvm-src-15.0.6/llvm/include/llvm/CodeGen/MachineRegisterInfo.h:112:3: internal compiler error: Segmentation fault
>   112 |   }
>       |   ^
> ```
> 
> [gnp7zdjb5jfqdx1a4lxfmi1l1dxdn3c5-llvm-15.0.6.drv.log.gz](https://github.com/NixOS/nixpkgs/files/10489552/gnp7zdjb5jfqdx1a4lxfmi1l1dxdn3c5-llvm-15.0.6.drv.log.gz)

Do you get it on master ? Even with one jobs at the time ? if yes open an issue please, so we don't loose it here.
