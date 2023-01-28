From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Mesa spring cleaning
Date: Sat, 28 Jan 2023 14:05:39 +0000
Message-ID: <213158.c1407406221@nixpkgs.nixlore.dev>
In-Reply-To: <213158@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158#issuecomment-1407406221
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux:
```
FAILED: src/intel/isl/libisl_tiled_memcpy.a.p/isl_tiled_memcpy_normal.c.o 
gcc -Isrc/intel/isl/libisl_tiled_memcpy.a.p -Isrc/intel/isl -I../src/intel/isl -Iinclude -I../include -Isrc -I../src -Isrc/mesa -I../src/mesa -I../src/gallium/include -Isrc/intel -I../src/intel -Isrc/util -I../src/util -I/n>
gcc: error: unrecognized command line option '-msse2'
```
