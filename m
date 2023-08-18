From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gawkextlib: unstable-2019-11-21 -> unstable-2022-10-20
Date: Fri, 18 Aug 2023 18:07:56 +0000
Message-ID: <250000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250000
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Version bump and remove broken extension.

[gawk-haru](https://sourceforge.net/p/gawkextlib/code/ci/master/tree/haru/) (PDF generation) has [been broken](https://github.com/NixOS/nixpkgs/issues/191072) for some time

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Fixes: https://github.com/NixOS/nixpkgs/issues/191072

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250000
base-commit: 4c254fe09db35027b619c0eb4e21f2164804f987
