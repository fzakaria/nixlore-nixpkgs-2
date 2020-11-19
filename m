From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rippled: unbreak adding libnsl
Date: Thu, 19 Nov 2020 09:24:52 +0000
Message-ID: <104220.c730242998@nixpkgs.nixlore.dev>
In-Reply-To: <104220@nixpkgs.nixlore.dev>
References: <104220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104220#issuecomment-730242998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following on non NixOS.

```
CMake Error at /nix/store/3n8l407vj5fw9q3yx6w0b0hhyg2f19ry-cmake-3.18.4/share/cmake-3.18/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/n3r351j7vfr2bv95fp6miz3l8741jdb4-gcc-wrapper-9.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/rippled/build/CMakeFiles/CMakeTmp

    Run Build Command(s):/nix/store/kzdxdj5lis8d9lwjhmgzdxqbnhjhg277-gnumake-4.3/bin/make cmTC_65029/fast && /nix/store/kzdxdj5lis8d9lwjhmgzdxqbnhjhg277-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_65029.dir/build.make CMakeFiles/cmTC_65029.dir/build
    make[1]: Entering directory '/build/rippled/build/CMakeFiles/CMakeTmp'
    make[1]: /bin/sh: No such file or directory
    make[1]: *** [CMakeFiles/cmTC_65029.dir/build.make:84: CMakeFiles/cmTC_65029.dir/testCCompiler.c.o] Error 127
    make[1]: Leaving directory '/build/rippled/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_65029/fast] Error 2





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)
```
