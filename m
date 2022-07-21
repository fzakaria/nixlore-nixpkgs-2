From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: gcc-arm-embedded: add version 11.2
Date: Thu, 21 Jul 2022 10:01:30 +0000
Message-ID: <182325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182325
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer GCC version for arm embedded development

###### Description of changes

Added a nix expression to build GCC 11 for arm embedded development. I'm not sure, I think an entry in all-packages.nix might still be missing for it to take effect?
Tested: Binaries work as expected.
Still open to do: Meta information, maintainers.

###### Things done


- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested, as applicable:
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). (*hopefully*)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182325
base-commit: a174de16edfc6aa0893530b9a95d0bd0c2a952b7
