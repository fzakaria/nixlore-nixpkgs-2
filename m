From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Kicad: 5.1.8 -> 5.1.9
Date: Wed, 23 Dec 2020 13:01:14 +0000
Message-ID: <107467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107467
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
new stable version tagged

###### Things done
fixed update.sh to handle multiple responses from `git ls-remote --heads --tags` (taking the last rather than the first response)
run update.sh to update stable and unstable

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
 - `8 packages updated:
kicad-with-packages3d (5.1.8 → 5.1.9) kicad (5.1.8 → 5.1.9) python39Packages.kicad (5.1.8 → 5.1.9) python38Packages.kicad (5.1.8 → 5.1.9) python37Packages.kicad (5.1.8 → 5.1.9) kicad-small (5.1.8 → 5.1.9) kicad-unstable (2020-12-01 → 2020-12-23) kicad-unstable-small (2020-12-01 → 2020-12-23)`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - stable: `6347308864 -> 6764336248`
  - unstable: `6925383008 -> 6926087408`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107467
base-commit: 08970e66abb4c599af819e3db864dc6106c34632
