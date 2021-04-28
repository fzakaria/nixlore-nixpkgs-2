From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Wed, 28 Apr 2021 11:11:59 +0000
Message-ID: <120903.c828369576@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#issuecomment-828369576
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on darwin:
```
building
build flags: SKIPSTUBS=all SKIPPLUGINS=all SKIPUTILS=all SKIPMISC=all APPEND_CPPPATH=/nix/store/a3ivq0jmvxd819zj3315sbg422yrr15i-includes/include APPEND_LIBPATH=/nix/store/dka0aagxrkjfni0amnbgr9zkr9fy6b89-zlib-1.2.11/lib NSIS_CONFIG_CONST_DATA=no PREFIX=/nix/store/vc70m2430ijagnwxa3fg4pyf9d2v3dh0-nsis-3.06.1
scons: Reading SConscript files ...
Mkdir("build/urelease/config")
WARNING: VER_PACKED not set, defaulting to 0x03005666!
Delete("nsis-28-Apr-2021.cvs")
Delete(".instdist")
Delete(".test")
Using GNU tools configuration
Checking for compiler flag -fno-tree-loop-distribute-patterns... no
Checking for linker flag $MAP_FLAG... no
Checking for linker flag -s... no
Checking for linker flag $MAP_FLAG... no
Checking for linker flag -s... no
Checking for memcpy requirement... yes
Checking for memset requirement... yes
Checking for linker flag -pthread... no
Checking for __BIG_ENDIAN__... yes
gcc --version
sh: gcc: command not found
scons: *** Error 127
g++ --version
sh: g++: command not found
scons: *** Error 127
Checking for C library gdi32... no
Checking for C library user32... no
Checking for C library pthread... no
Checking for C library iconv... no
Checking for C library shlwapi... no
Checking for C library oleaut32... no
Checking for C library z... no
zlib (darwin) is missing!
```
