From: "tdillenburg" <tdillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nsxiv: init at 27.1
Date: Wed, 13 Oct 2021 13:00:11 +0000
Message-ID: <141497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[sxiv](https://github.com/muennich/sxiv/) repository has been archived. Development's been moved to [nsxiv](https://github.com/nsxiv/nsxiv). Add nsxiv package to nixpkgs.

The package is essentially the same as [sxiv](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/sxiv/default.nix). I just ommited the maintainer because I was not sure it should be the same.

###### Things done

- Built on platform(s)
  - [X] NixOS 21.11
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141497
base-commit: eb3a3725e43f7d9b3408555e18a7ecacf07148f0
