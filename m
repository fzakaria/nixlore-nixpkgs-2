From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Initial support for OpenRISC 1000
Date: Fri, 17 Jul 2020 20:16:16 +0000
Message-ID: <93368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93368
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

https://github.com/NixOS/mobile-nixos/issues/183#issuecomment-659865562

This will be required to build `crust` a firmware for the Pinephone.

This is heavily inspired from @cleverca22's vc4 PR.

## Status

This currently builds GNU Hello

```
 ~/tmp/nixpkgs/nixos-unstable $ nix-build -A pkgsCross.or1k.hello
/nix/store/fisgprfv00mwfacxilj5r07v0w5ir2s0-hello-2.10-or1k-elf

 ~/tmp/nixpkgs/nixos-unstable $ file result/bin/hello 
result/bin/hello: ELF 32-bit MSB executable, OpenRISC, version 1 (SYSV), statically linked, not stripped
```

* * *

cc @noneucat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93368
base-commit: 32fdf2118ce78744e30dd512c1d5a13ae2eb03f2
