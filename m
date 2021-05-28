From: "rvarago" <rvarago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cargo-bitbake: init at 0.3.15
Date: Fri, 28 May 2021 17:34:28 +0000
Message-ID: <124781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124781
X-GitHub-Login: rvarago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dear Nix community,

First of all, thank you for such a fantastic project!

This PR intends to include [cargo-bitbake](https://github.com/meta-rust/cargo-bitbake), a Cargo extension to generate BitBake recipes for Cargo projects.

I would be grateful if you could let me know whether the PR is reasonable.

Cheers ^-^.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124781
base-commit: 0d698e61863a9920fa92eb5fe6fa10cab4e415e0
