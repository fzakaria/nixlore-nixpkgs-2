From: "danielstaleiny" <danielstaleiny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgrest: 7.0.0 -> 7.0.1
Date: Wed, 22 Jul 2020 09:13:42 +0000
Message-ID: <93632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93632
X-GitHub-Login: danielstaleiny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change dependency protolude to depend on 0.3.0
- change configurator-pg dependency for protolude to depend on 0.3.0 as well

###### Motivation for this change
To get latest version of Postgrest which is 7.0.1
[hackage postgrest](https://hackage.haskell.org/package/postgrest)
###### Things done
Bump version of postgrest to 7.0.1
- change dependency protolude to depend on 0.3.0
- change configurator-pg dependency for protolude to depend on 0.3.0 as well

configurator-pg needs to have same protolude, so I had to bump version for it as well. 
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93632
base-commit: 9b4489712c21b0e18789644a00faf475e4cf27f0
