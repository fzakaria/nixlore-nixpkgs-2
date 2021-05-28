From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Fri, 28 May 2021 14:19:03 +0000
Message-ID: <124758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

DMD D compiler updated as usual, but this time with a twist: the user can install either the old or the new DMD.

The Dlang standard library APIs and some DUB packages are often picky about what D compiler version one uses, so I think it's best to let the user to pick the version wanted.

This is also easier for maintenance of D-sourced packages, since they are not necessary to update with the compiler.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124758
base-commit: 0e47517d433ee0ef0614428d8adbcbe87632c1a4
