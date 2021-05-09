From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libsForQt5.mauikit: 1.2.1 -> 1.2.2
Date: Sun, 09 May 2021 12:18:49 +0000
Message-ID: <122332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122332
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Index fails to run with
```
URL recived is not a local file QUrl("/home/rschuetz/.local/share/maui/accounts.db")
ACCOUNTS LIST QVector()
QFileSystemWatcher::addPaths: list is empty
QQmlApplicationEngine failed to load component
qrc:/main.qml:14:1: module "org.kde.mauikit" is not installed
```
and I have no clue why, so I filed an upstream issue: https://invent.kde.org/maui/index-fm/-/issues/42.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122332
base-commit: 0b973eaa9441f894c65e5008a042b21025f6ff44
