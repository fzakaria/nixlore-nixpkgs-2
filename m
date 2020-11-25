From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Wed, 25 Nov 2020 03:01:37 +0000
Message-ID: <104848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add new kstars required dependency (stellarsolver) to nixpkgs, and update kstars to 3.5.0. Also updates kstars to use newer version of qt (5.15) and cleans up some mistakes I made in previous update to kstars (deviating from nixpkgs wiki recommendation to use imported mkDerivation instead of wrapQtApps hook).

ksutils.cpp patch also updated to support xplanet binary in the nix store.

Also adding myself as a maintainer to receive pings about kstars, I can force push that out if it's inappropriate.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104848
base-commit: 05140d25dcb5f491613b0c76bd39eecd97241948
