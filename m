From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] koreader: 2021.03 -> 2021.09
Date: Fri, 08 Oct 2021 01:09:39 +0000
Message-ID: <140912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140912
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to most recent koreader release

This supercedes #120816 which was failing due to a new dependency; not sure why this new version doesn't crash on launch but i can confirm that EPUBs, PDFs and MOBI files load properly on this build in NixOS x86_64. Maybe it was related to luajit version or so...

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @contrun @neonfuz for review; this is my first nixpkgs pull request so please guide me patiently :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140912
base-commit: 842cdaae873deaf4e859119f2aa2e6f85c3dc694
