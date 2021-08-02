From: "maggicl" <maggicl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 11:15:34 +0000
Message-ID: <132407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The [autosuspend](https://github.com/NixOS/nixpkgs/issues/132392) package is missing from nixpkgs and this PR includes an appropriate derivation and module to use it.
Resolves #132392

###### Things done
Writing a basic derivation and module definition for autosuspend.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS (package not compatible)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking (not a package update)
  - [ ] (Module updates) Added a release notes entry if the change is significant (not a module update)
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) (misses valid maintainer).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132407
base-commit: 3091daa5208a904c7f12f2141a8a0e6dde49662a
