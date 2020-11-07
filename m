From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.4.2 -> 3.0.1
Date: Sat, 07 Nov 2020 17:42:25 +0000
Message-ID: <103092.c723473669@nixpkgs.nixlore.dev>
In-Reply-To: <103092@nixpkgs.nixlore.dev>
References: <103092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103092#issuecomment-723473669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Error at /nix/store/d92w6yzgr7zcy69h1askyzpq988w39f1-cmake-3.18.2/share/cmake-3.18/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/source/build/CMakeFiles/CMakeTmp

    Run Build Command(s):/nix/store/8b1waa7x32dgdd66dfkgj0aiw1ny6yay-gnumake-4.3/bin/make cmTC_31b31/fast && /nix/store/8b1waa7x32dgdd66dfkgj0aiw1ny6yay-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_31b31.dir/build.make CMakeFiles/cmTC_31b31.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeTmp'
    make[1]: /bin/sh: No such file or directory
    make[1]: *** [CMakeFiles/cmTC_31b31.dir/build.make:84: CMakeFiles/cmTC_31b31.dir/testCCompiler.c.o] Error 127
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_31b31/fast] Error 2





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:4 (project)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
```
