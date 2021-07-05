From: "NKJe" <NKJe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 15:45:11 +0000
Message-ID: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ProtonVPN has release two new interfaces for using their VPN service. This PR includes both, however, if requested it can be split. Furthermore it includes a suggestion for renaming the old packages protonvpn packages. This is suboptimal, but so are the alternatives. Solutions:
- The aforementioned solution: this results in users being forced to update their packages to this (possibly breaking), but allow them to used the old packages
- Make this PR a version bump to the old packages: this results in users being forced to update their packages to this (possibly breaking)
- Give these packages a new name possibly adding `official`, however this could still possibly confuse new users.

I will update the PR according to the wishes of the community. I've not currently added myself as maintainer, as the maintainers of the old packages might wish to continue to maintain this.

The PR also includes two direct dependencies, which are common for both packages. Hopefully this PR can act as a foundation for getting these packages in to nixpkgs.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129333
base-commit: 6205812d88a5332f2d7f08570e8b17bcf13f518b
