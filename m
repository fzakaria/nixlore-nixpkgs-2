From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 12:25:02 +0000
Message-ID: <142850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This originates from https://github.com/kubukoz/scala-cli.nix, wanted to make it more discoverable :)

###### Motivation for this change

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - aarch64-linux
  - [x] x86_64-darwin
  - aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~ not applicable
- [ ] ~Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`~ - not applicable
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] ~(Package updates) Added a release notes entry if the change is major or breaking~ N/A
  - [ ] ~(Module updates) Added a release notes entry if the change is significant~ N/A
  - [ ] ~(Module addition) Added a release notes entry if adding a new NixOS module~ N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142850
base-commit: 7cb82625b086d04cf5c40c964b6efd9e30125814
