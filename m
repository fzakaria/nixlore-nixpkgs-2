From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.sqlalchemy: 1.3.20 -> 1.3.23
Date: Tue, 02 Feb 2021 14:46:45 +0000
Message-ID: <111653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111653
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New upstream releases
https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_3_21
https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_3_22
https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_3_23

The tests took their sweet time, so while they were running I added xdist to parallelize them.
```
# before
=============== 10312 passed, 1211 skipped in 665.06s (0:11:05) ================
# after
=============== 10312 passed, 1211 skipped in 259.32s (0:04:19) ================
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/111653
base-commit: ce9de14677786843e25c68441d691322ee440379
