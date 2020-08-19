From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: wtf-peewee: 3.0.1 -> 3.0.2
Date: Wed, 19 Aug 2020 16:51:29 +0000
Message-ID: <95811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95811
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
v3.0.1 had a test failing, ref https://discourse.nixos.org/t/problem-building-python3-8-wtf-peewee-3-0-1-drv/8618. v3.0.2 fixed that, ref https://github.com/coleifer/wtf-peewee/issues/54.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95811
base-commit: bd0e645f02416acb1683e458b4ed3ef4f9b09da9
