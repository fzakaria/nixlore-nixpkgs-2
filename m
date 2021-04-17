From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] btrfs-heatmap: 8 -> 9; python.pkgs.btrfs: 11 -> 12
Date: Sat, 17 Apr 2021 21:33:10 +0000
Message-ID: <119753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119753
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
new versions came out a while ago

###### Things done
updated btrfs-heatmap to latest version
change btrfs-heatmap to use in-tree man page
changed btfs-heatmap to use the renamed executable

updated python.pkgs.btrfs to latest version (in this PR as btfrs-heatmap's docs refer to v12)
  (this is a dependency of btfs-heatmap, though it works with v11 and v12)
change python.pkgs.btfs to get source from github as v12 isn't published on pypi

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/41g33y7dqdnsd7gbpq457v3a6dk5g3dp-python3.8-btrfs-11	   98558656`
  - `/nix/store/dyhjxhbmrjr2dccwvjl7acdyd5fqy1zp-btrfs-heatmap-8	   98584136`
  - `/nix/store/c1vicpq9idgmdq2kdqcmilqgdwfl148i-python3.8-btrfs-12	   98604088`
  - `/nix/store/96qp7vchj1pwbfzp66sz450lbni72lw0-btrfs-heatmap-9	   98630440`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119753
base-commit: b1c9917f71a449a53356df2231ab6ff4a4e8c09e
