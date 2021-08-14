From: "NetForceExplorer" <NetForceExplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Sat, 14 Aug 2021 19:06:23 +0000
Message-ID: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif and not currently packaged for Nix. I intend to maintain this derivation and want to get more involved, hence adding myself as a maintainer.

This is my first contribution to an open-source project and I welcome every feedback.

###### Things done
	- maintainer-list.nix: add netforceexplorer (me)
      	- all-packages.nix: add grace
	- default.nix: build instructions for grace

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134067
base-commit: a55646b8a8a969f6de4d55510a5b439d9533978b
