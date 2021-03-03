From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pijul: 1.0.0-alpha.38 -> 1.0.0-alpha.46
Date: Wed, 03 Mar 2021 07:30:20 +0000
Message-ID: <114959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114959
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> Pierre-Étienne Meunier: Just released Pijul-1.0.0-alpha.39, using the new backend. This is the final repository format for 1.0.

> Pierre-Étienne Meunier: Existing repositories are incompatible with this new format, but the change format and the protocol stay the same, hence cloning/pushing/pulling over the network still works.

> Pierre-Étienne Meunier: ...We just changed the storage backend, so your old repositories might have trouble. Cloning them from the Nest should work.

> Pierre-Étienne Meunier: You can install Pijul 1.0.0-alpha.38, push your repositories to the Nest, install the latest Pijul and clone them back.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/114959
base-commit: 694721374b47b881c816fd5cb870c36c26102bf5
