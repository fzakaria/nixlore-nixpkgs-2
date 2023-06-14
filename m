From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: batctl for riscv64
Date: Wed, 14 Jun 2023 06:54:40 +0000
Message-ID: <237690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237690
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Failed to cross compile batctl package for riscv64 using nixpkgs on **Ubuntu**.  Nix is not able to meat the dependency for the package:

`Makefile:116: *** No libnl-3.0 development libraries found!.  Stop.`

While the package successfully cross compiles on a **NixOS** machine.

Steps to reproduce the behavior:
1. Install nix environment on a Ubuntu machine. and cross compile batctl package for riscv64. Below is the command I am using:
`   nix-build '<nixpkgs>' -A pkgsCross.riscv64.batctl`

### Build log

attached

### Metadata

nix-info not availble on Ubuntu

[log.txt.txt](https://github.com/NixOS/nixpkgs/files/11742539/log.txt.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237690
