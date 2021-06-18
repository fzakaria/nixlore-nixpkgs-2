From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protege-distribution: init at 5.5.0
Date: Fri, 18 Jun 2021 19:14:58 +0000
Message-ID: <127396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127396
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Stanford's Protege is the major open source OWL2 ontology editor for the Semantic Web. Although a web version is available and ready to run on any platform, the desktop version offers some more advanced functionalities (e.g. pluggable reasoner support) and, of course, offline operation.

The packaged application is the "distribution" version, that comes into a zip archive bundled with a collection of third-party plugins. All licenses for such plugins have been included in the meta-attributes.

For now, this is the only packaged version I can provide. In the future, as soon as I manage to get Maven builds work under Nix, I hope to be able to include the "bare" version compiled from the upstream repository, with no included plugins and better patches.

This application is supposedly platform-independent but, since I don't have a Darwin system available, I cannot guarantee functionality of this package on such OS. Help is welcome.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127396
base-commit: 28b1fb963080b12ecd6a067e6fba8c9bf8b01eb6
