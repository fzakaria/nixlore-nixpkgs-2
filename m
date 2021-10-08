From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Drop Python 2
Date: Fri, 08 Oct 2021 21:29:52 +0000
Message-ID: <141027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141027
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~The build doesn't succeed yet but this should be fixable. I currently lack time but I'll try to get it to work within a few weeks (I should have some time during the weekends).
Feel free to help if you have time (you can also replace my PR and reuse my work).~~

Relevant upstream issue: [Get chromium/src/ compiling with Python 3](https://bugs.chromium.org/p/chromium/issues/detail?id=1112471)
- Related issues:
  - [Make our code work with Python 3](https://bugs.chromium.org/p/chromium/issues/detail?id=942720)
  - [Support Python 3 for Chromium development (in src.git)](https://bugs.chromium.org/p/chromium/issues/detail?id=941669)

(https://app.element.io/#/room/#dev:nixos.org/$nRxBuaBwE-00H9XdIMGUmlhuWsb9JHK55aakd_nuTig)
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141027
base-commit: ba1fedf17526c07d434c01c0a575a0b746d743fc
