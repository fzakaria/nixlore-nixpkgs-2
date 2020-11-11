From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: 2020-06-17 -> 2020-11-06
Date: Wed, 11 Nov 2020 01:53:36 +0000
Message-ID: <103123.c725077140@nixpkgs.nixlore.dev>
In-Reply-To: <103123@nixpkgs.nixlore.dev>
References: <103123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103123#issuecomment-725077140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error when compiling.
```
_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/nvh8qksd7s0qydhjdgzgd7ns002nqm7g-swiftshader-2020-11-06
-- The C compiler identification is GNU 9.3.0
-- The CXX compiler identification is GNU 9.3.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin/gcc
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin/gcc
-- Check for working C compiler: /nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin/gcc - broken
CMake Error at /nix/store/4fiibyqiq5y0dc1ma3far935r2sn58ak-cmake-3.18.2/share/cmake-3.18/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/SwiftShader-4ed9d34/build/CMakeFiles/CMakeTmp

    Run Build Command(s):/nix/store/kql5zqxkk5xmnmpfcyfzydbvw444i9i8-gnumake-4.3/bin/make cmTC_c89fc/fast && /nix/store/kql5zqxkk5xmnmpfcyfzydbvw444i9i8-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_c89fc.dir/build.make CMakeFiles/cmTC_c89fc.dir/build
    make[1]: Entering directory '/build/SwiftShader-4ed9d34/build/CMakeFiles/CMakeTmp'
    make[1]: /bin/sh: No such file or directory
    make[1]: *** [CMakeFiles/cmTC_c89fc.dir/build.make:84: CMakeFiles/cmTC_c89fc.dir/testCCompiler.c.o] Error 127
    make[1]: Leaving directory '/build/SwiftShader-4ed9d34/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_c89fc/fast] Error 2





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:19 (project)


-- Configuring incomplete, errors occurred!
See also "/build/SwiftShader-4ed9d34/build/CMakeFiles/CMakeOutput.log".
See also "/build/SwiftShader-4ed9d34/build/CMakeFiles/CMakeError.log".
```
