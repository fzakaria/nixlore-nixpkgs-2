From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ponyc: 0.41.1 -> 0.42.0
Date: Wed, 07 Jul 2021 19:49:30 +0000
Message-ID: <129572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129572
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

* Don't allow PONYPATH to override standard library [PR #3780](https://github.com/ponylang/ponyc/pull/3780) [Security Related]
* Fix bug where Flags.remove could set flags in addition to unsetting them [PR #3777](https://github.com/ponylang/ponyc/pull/3777)
* Allow Flags instances to be created with a set bit encoding [PR #3778](https://github.com/ponylang/ponyc/pull/3778)
* Fix "iftype" expressions not being usable in lambdas or object literals [PR #3763](https://github.com/ponylang/ponyc/pull/3763)
* Fix code generation for variadic FFI functions on arm64 [PR #3768](https://github.com/ponylang/ponyc/pull/3768)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129572
base-commit: 5e8bfbb4c7fd0534d9aa4b1b54da278f96ee3512
