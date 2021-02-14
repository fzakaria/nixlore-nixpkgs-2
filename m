From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_adoptopenjdk-bin:_11.0.9_->_11.0.10,_15.0.1_->_15.0?= =?utf-8?q?.2,_8.0.272_->_8.0=E2=80=A6?=
Date: Sun, 14 Feb 2021 13:46:45 +0000
Message-ID: <113120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113120
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update OpenJDK
8.0.282: https://builds.shipilev.net/backports-monitor/release-notes-openjdk8u282.txt https://www.oracle.com/java/technologies/javase/8u281-relnotes.html
11.0.10: https://www.oracle.com/java/technologies/javase/11-0-10-relnotes.html
15.0.2: https://www.oracle.com/java/technologies/javase/15-0-2-relnotes.html
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/113120
base-commit: 047da2538527cf65c8a117ed5d5552bcd819321d
