From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatboot: 11.2.0-4 -> 12.1.0-2
Date: Wed, 03 Aug 2022 20:19:10 +0000
Message-ID: <182414.c1204432909@nixpkgs.nixlore.dev>
In-Reply-To: <182414@nixpkgs.nixlore.dev>
References: <182414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182414#issuecomment-1204432909
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 182414` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- coreboot-toolchain.aarch64
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.nds32le
- coreboot-toolchain.ppc64
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
- ghdl (ghdl-mcode)
- ghdl-llvm
- gnat10
- gnat11
- gnat6
- gnat9
- yosys-ghdl

  20 packages built:

- gnat (gnat12)
- gnatboot
- gnatcoll-core
- gnatcoll-db2ada
- gnatcoll-gmp
- gnatcoll-iconv
- gnatcoll-lzma
- gnatcoll-omp
- gnatcoll-postgres
- gnatcoll-python3
- gnatcoll-readline
- gnatcoll-sql
- gnatcoll-sqlite
- gnatcoll-syslog
- gnatcoll-xref
- gnatcoll-zlib
- gnatinspect
- gprbuild
- gprbuild-boot
- xmlada

Diff LGTM. Also tested compiling and running a simple program: https://sandbox.mc.edu/~bennet/ada/examples/calc_adb.html
