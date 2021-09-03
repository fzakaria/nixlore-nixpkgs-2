From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: Fix the build on AArch64
Date: Fri, 03 Sep 2021 21:10:51 +0000
Message-ID: <136574.c912812798@nixpkgs.nixlore.dev>
In-Reply-To: <136574@nixpkgs.nixlore.dev>
References: <136574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136574#issuecomment-912812798
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it now fails during the linking:
```
collect2: error: ld returned 1 exit status
make[2]: *** [tools/llvm-shlib/CMakeFiles/LLVM.dir/build.make:308: lib/libLLVM-13.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:33523: tools/llvm-shlib/CMakeFiles/LLVM.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 74%] Linking CXX static library ../../../../lib/libLLVMExegesisX86.a
[ 74%] Built target LLVMExegesisX86
make: *** [Makefile:171: all] Error 2
builder for '/nix/store/x3w4hdzx59wp66j4l6ps29xagawz3dkk-llvm-13.0.0-rc2.drv' failed with exit code 2
```

I don't have enough time to have a look at it.
