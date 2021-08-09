From: "piemadd" <piemadd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nodejs-16_x: 16.5.0 -> 16.6.1
Date: Mon, 09 Aug 2021 03:20:35 +0000
Message-ID: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214
X-GitHub-Login: piemadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/nodejs/node/releases/tag/v16.6.1
TLDR:
- Brings NPM version to 7.20.3
- Fixes some bugs
- (Hopefully) Fixes issue with building for Darwin (16.6.0 wouldn't build for some reason - https://github.com/NixOS/nixpkgs/commit/c73d1006a216134713593a54686bca21976b443e)

> BTW this is one of my first commits to a large repo so if I've done anything wrong please let me know so I can fix it. I've done my best to follow examples and instructions, though I know that due to me being new I am prone to mistakes. Thank you.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133214
base-commit: 5f746317f10f7206f1dbb8dfcfc2257b04507eee
