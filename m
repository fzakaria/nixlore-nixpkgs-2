From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Fri, 27 May 2022 17:53:33 +0000
Message-ID: <174248.c1139895064@nixpkgs.nixlore.dev>
In-Reply-To: <174248@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#issuecomment-1139895064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux fails to build
``` 
during RTL pass: reload
In file included from /build/source/aten/src/ATen/Parallel.h:153,
                 from /build/source/aten/src/ATen/native/cpu/UnaryOpsKernel.cpp:11,
                 from /build/source/build/aten/src/ATen/native/cpu/UnaryOpsKernel.cpp.DEFAULT.cpp:1:
/build/source/aten/src/ATen/ParallelOpenMP.h: In function ‘_ZN2at8internal15invoke_parallelIZNS_3vml7DEFAULT7vlgammaIfEEvPT_PKS5_lEUlllE_EEvlllRS7_._omp_fn.0’:
/build/source/aten/src/ATen/ParallelOpenMP.h:22:9: internal compiler error: Max. number of generated reload insns per insn is achieved (90)
   22 | #pragma omp parallel
      |         ^~~
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
[3063/3450] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/RegisterCPU.cpp.ocpp.o.cpp.o.o.oon.cpp.o
ninja: build stopped: subcommand failed.
```
