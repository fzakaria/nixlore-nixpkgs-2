From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] enlightenment.enlightenment: 0.23.1 -> 0.24.0, cleanup and fixes
Date: Fri, 22 May 2020 11:32:48 +0000
Message-ID: <88603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88603
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~**Needs testing.**~~

- enlightenment.enlightenment: format
- enlightenment.enlightenment: 0.23.1 -> [0.24.0](https://www.enlightenment.org/news/e24.0)
- enlightenment.enlightenment: update dependence list
- enlightenment.enlightenment: no need to fix edje_cc path
- enlightenment.enlightenment: provides display manager session
- nixos/enlightenment: use display manager session packages
- nixos/enlightenment: no need to explicitly set XDG_MENU_PREFIX
- nixos/enlightenment: remove some themes and xauth
- nixos/enlightenment: add ephoto and rage
- enlightenment.enlightenment: do not explicitly enable parallel building
- enlightenment.enlightenment: fix setuid wrappers (see also https://github.com/NixOS/nixpkgs/issues
- nixos/tests/enlightenment: fix some steps in the first time wizard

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88603
base-commit: fb1c7bf633dc24f6312cb77385bd8549e12fded8
