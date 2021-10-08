From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Fri, 08 Oct 2021 23:16:34 +0000
Message-ID: <141040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes nixpkgs simgrid in sync with NUR-Kapack's.
- use latest SimGrid release
- enable the python binding (in new output "python")

[Here](https://github.com/oar-team/nur-kapack/commits/57f34c9de41d6ffe71b74ea0b87e3cf52fb81361/pkgs/simgrid/simgrid329.nix) is the detailed history of changes in NUR-Kapack that led to this commit.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.
- [x] Checked that closure size did not increase.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141040
base-commit: f23731c7681a2aa74f5f8ac20363c8eb17ca148a
