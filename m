From: "jamesandariese" <jamesandariese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] yabai: 3.3.4 -> 3.3.10
Date: Thu, 29 Jul 2021 02:21:12 +0000
Message-ID: <131911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131911
X-GitHub-Login: jamesandariese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also changes it from using darwin.apple_sdk to the darwin.xcode.
this wasn't done because it's a better method (it's probably worse?)
but because I was having troubles.  Some of the discussion can be seen

https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$lqtsgJyP98Gf-ZGjlFL6LYtkuauDoX-ItsO3wDPpzlw?via=matrix.org&via=supersandro.de&via=nerdsin.space

###### Motivation for this change
This allows adding scripting additions to big sur without an error.  It should also be even better isolated from system xcode now since it's explicitly downloading one and using it and its frameworks.  I'm not 100% certain about this since I'm pretty new (okay, brand new) to nix.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131911
base-commit: dbede767093cd5b539d4fefd3d63ea27f44f724b
