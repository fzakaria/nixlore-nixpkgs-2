From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] surelog: init at 1.35
Date: Mon, 08 Aug 2022 05:01:17 +0000
Message-ID: <185626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185626
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

New package.

Surelog is a SystemVerilog 2017 Pre-processor, Parser,
Elaborator, and UHDM Compiler.

URL: https://github.com/chipsalliance/Surelog

It is used to parse the hardware description language
SystemVerilog and provide an intermediate format (UHDM) that
then can be used in other tools that need SystemVerilog
support for FPGAs and ASICs. There is a plug-in for Yosys
that can use it (will package separately)

Part of an effort to get more hardware development software readily
installable in nixos.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable
     - included `checkPhase`, that runs the unit tests.
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) 
_does not apply, new package, no dependencies yet_
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185626
base-commit: fbc83a03b14f6d4dbb6030a1eb25e23ec0ee372e
