From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mplus-outline-fonts: add github release
Date: Wed, 22 Dec 2021 07:58:02 +0000
Message-ID: <151705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151705
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[The new, revamped (pre)release](https://github.com/coz-m/MPLUS_FONTS) of the M+ font superfamily is highly deserving of inclusion, and is meant to replace the OSDN release for good. I've chosen to add a (sub)package instead of replacing the existing one so that we don't break existing user configurations (the fonts have been renamed and reshuffled across the two releases).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux, NixOS (with `--option sandbox true`)
- ~~Tested, as applicable~~ (inapplicable)
- ~~Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)~~ (nothing depends on this package)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @henrytill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151705
base-commit: 4d0adc220d3cfd7450a24ae793a72be07cfa745e
