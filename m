From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Thu, 27 Aug 2020 05:10:32 +0000
Message-ID: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New features from https://github.com/openzfs/zfs/releases/tag/zfs-2.0.0-rc1

 -   Unified code base for Linux and FreeBSD
 -   Redacted `zfs send/recv`
 -   Persistent L2ARC
 -   Sequential resilvering
 -   zstd compression
 -   Log spacemaps
 -   Fast clone deletion
 -   Sectional zfs/zpool man pages
 -   Added `zpool wait` subcommand
 -   Improved `zfs share` scalability

Also the `__vmalloc` patch is now part of the tree: https://github.com/openzfs/zfs/commit/080102a1b686a36adaec3a11a9778783462429e8

Fixes #96348

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96432
base-commit: c5f5462eb4d7d7e8f8804df34705843f45176b74
