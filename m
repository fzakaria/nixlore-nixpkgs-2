From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: fix build on darwin
Date: Sat, 17 Dec 2022 14:55:39 +0000
Message-ID: <205243.c1356293387@nixpkgs.nixlore.dev>
In-Reply-To: <205243@nixpkgs.nixlore.dev>
References: <205243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205243#issuecomment-1356293387
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed again. This is where the errors begin:
```
[ 52%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/AMDGPUPerfHintAnalysis.cpp.o
error: building of '/nix/store/xx984fk6hss2ycvp1s5241d0l5m3rrdv-llvm-11.1.0.drv!lib,out' from .drv file timed out after 3600 seconds
error: 1 dependencies of derivation '/nix/store/f8r8nc89dnfdrhfwyldldbyx7rvn3aqx-cctools-binutils-darwin-973.0.1.drv' failed to build
```
Is it just taking too long?
