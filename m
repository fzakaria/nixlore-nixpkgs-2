From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus-engines.mozc: 2.23.4206.102 -> 2.26.4423.100
Date: Sun, 04 Jul 2021 15:48:02 +0000
Message-ID: <129249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129249
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating to the latest build because I want https://github.com/google/mozc/commit/467a91c5b237ef9f519075b42e7c4585281e168f.

Note that the previous version (build 4206) was [already](https://github.com/google/mozc/blob/91cc1e19ef34aeb12888b697fefa52907f1a834d/src/data/version/mozc_version_template.bzl#L31-L36) 2.26 and not 2.23.

I removed the part where we fetch `japanese-usage-dictionary` ourselves and replace it in the source, because it's already a submodule upstream with the exact same revision, so I don't see the point.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @gebner @ericsagnes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129249
base-commit: 8001cd5ac0bf13765a9b05e094d64d307ea53b5c
