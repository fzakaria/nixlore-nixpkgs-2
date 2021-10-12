From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irrlicht: fix build on aarch64
Date: Tue, 12 Oct 2021 22:03:55 +0000
Message-ID: <141219.c941633444@nixpkgs.nixlore.dev>
In-Reply-To: <141219@nixpkgs.nixlore.dev>
References: <141219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141219#issuecomment-941633444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minetest failed with

```
[ 97%] Building CXX object src/CMakeFiles/minetest.dir/settings.cpp.o
[ 97%] Building CXX object src/CMakeFiles/minetest.dir/staticobject.cpp.o
[ 98%] Building CXX object src/CMakeFiles/minetest.dir/terminal_chat_console.cpp.o
[ 98%] Building CXX object src/CMakeFiles/minetest.dir/texture_override.cpp.o
[ 98%] Building CXX object src/CMakeFiles/minetest.dir/tileanimation.cpp.o
[ 98%] Building CXX object src/CMakeFiles/minetest.dir/tool.cpp.o
[ 99%] Building CXX object src/CMakeFiles/minetest.dir/translation.cpp.o
[ 99%] Building CXX object src/CMakeFiles/minetest.dir/version.cpp.o
[ 99%] Building CXX object src/CMakeFiles/minetest.dir/voxel.cpp.o
[100%] Building CXX object src/CMakeFiles/minetest.dir/voxelalgorithms.cpp.o
[100%] Linking CXX executable ../../bin/minetest
/nix/store/10avvfvwvzj4y0z6zxij2qnz5pgqprg5-binutils-2.35.1/bin/ld: /nix/store/81ib6ifs0dg21g7sljdgwahx4qxr4bkq-irrlicht-1.8.4/lib/libIrrlicht.so: undefined reference to `png_init_filter_functions_neon'
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/minetest.dir/build.make:4717: ../bin/minetest] Error 1
make[1]: *** [CMakeFiles/Makefile2:394: src/CMakeFiles/minetest.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
builder for '/nix/store/xmsih3q6f7hqdl41a1r9n8akxl46amz5-minetest-5.4.1.drv' failed with exit code 2
```
