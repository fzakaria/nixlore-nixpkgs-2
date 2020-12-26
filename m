From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/40] KDE Applications: 20.12.0, KDE Frameworks: 5.77, dependencies, patches
Date: Sat, 26 Dec 2020 21:04:16 +0000
Message-ID: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgraded kde-applications and kde-frameworks to their most recent releases.

Some dependencies added & fixed for kde-applications, kde-frameworks and plasma5.

> This branch also includes the fix for fetch-kde-qt.sh from https://github.com/NixOS/nixpkgs/pull/104684. (But this could be omitted, if the "new" approach of downloading and hashing the archives is deemed more suitable)
(removed)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107666
base-commit: d4a33d75f2030abc5556ff2769cdc578bad316af
