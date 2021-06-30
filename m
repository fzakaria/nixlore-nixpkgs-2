From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cypress.tests.example: init, jsonplaceholder: init
Date: Wed, 30 Jun 2021 18:06:45 +0000
Message-ID: <128799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128799
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. automated tests for the `cypress` package
2. have an example of how to integrate `cypress`
3. add `jsonplaceholder`, a simple rest api placeholder / mock

`jsonplaceholder` is a dependency of `cypress-example-kitchensink`, which underlies `cypress.tests.example`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more ~NixOS~ test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - ~[ ]~ (Package updates) Added a release notes entry if the change is major or breaking
  - ~[ ]~ (Module updates) Added a release notes entry if the change is significant
  - ~[ ]~ (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
   - `nodePackages: Add jsonplaceholder` does not `init` a package; only configures node2nix
   - `nodePackages: Regenerate` does more than `init` the package
   - capitalization rules are unclear. Examples are lowercase, but git convention is sentence case.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128799
base-commit: 204f7dc3350f0b5c97b236c3fff0f65002c857f6
