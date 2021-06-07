From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "nixos/wireless: make wireless.interfaces mandatory"
Date: Mon, 07 Jun 2021 14:32:32 +0000
Message-ID: <126075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126075
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Only *warn*, not fail, when no wireless interfaces are configured.
Thix fixes the breakage caused by #125288, #125917.

###### Things done

- [x] Tested in the NixOS installer
- [x] Tested in a VM
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @grahamc @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126075
base-commit: ea8ebdb04473b0e3f68e674503f962cdd255b7e2
