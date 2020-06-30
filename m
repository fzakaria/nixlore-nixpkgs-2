From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ocamlPackages.angstrom 0.14.1 and update of all affected packages (encore, git)
Date: Tue, 30 Jun 2020 17:17:04 +0000
Message-ID: <91865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91865
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

angstrom 0.14 (now bugfixed [0.14.1](https://github.com/inhabitedtype/angstrom/releases/tag/0.14.1)) broke some libraries due to an API change, in nixpkgs `encore` and `git` (and indirectly the irmin libraries). Since [encore 0.5](https://github.com/mirage/encore/releases/tag/v0.5) and [git 2.1.3](https://github.com/mirage/ocaml-git/releases/tag/2.1.3) have been released, we can go to angstrom 0.14.1 in nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

If this is merged, #90630 can be closed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91865
base-commit: 5d4d7c24c72c53eb6a112027f5b32ba61e0939dc
