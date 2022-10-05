From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openasar: unstable-2022-08-07 -> unstable-2022-10-02
Date: Wed, 05 Oct 2022 09:23:58 +0000
Message-ID: <194565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194565
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds [updates to OpenASAR from recent days](https://github.com/GooseMod/OpenAsar/compare/e0870784008a584229d3094e0988f5da155c7fd7...c72f1a3fc064f61cc5c5a578d7350240e26a27af), most notably ones that make it work with Discord 0.0.20 (which broke user mods upon release).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @PedroHLC

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194565
base-commit: 47de42155e645e2a9da9e32b16a42052e6726c1c
