From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trojita: enable localization
Date: Sat, 29 Aug 2020 12:06:51 +0000
Message-ID: <96599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96599
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Fetch translation from the l10n-kf5 repo (see [l10n-fetch-po-files.py](https://invent.kde.org/pim/trojita/-/blob/master/l10n-fetch-po-files.py) for more details)
* Fix qt translations path (https://github.com/NixOS/nixpkgs/issues/86054)
* Fix version (`0.7.20200706` -> `unstable-2020-07-06`), see [Package naming](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming)
* Fix displayed version in "About Trojita" dialog (`0.7-git` -> `unstable-2020-07-06`)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96599
base-commit: e021b8eea9a3fc87baa3f150753c3226436b67b9
