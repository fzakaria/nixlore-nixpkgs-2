From: "0oAstro" <0oAstro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] siduck76-st: init at 0.8.4
Date: Sat, 04 Sep 2021 10:41:57 +0000
Message-ID: <136675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136675
X-GitHub-Login: 0oAstro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I love NixOS and wanted to contribute to the project. This is a popular custom build of st by creator of NvChad.

###### Things done
Add package: siduck76-st.nix (A very popular custom build of st)

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

#### Note
Sorry all commits do not match CONTRIBUTING guideline :p
I ran this command to test compilation `nix-shell -E 'with import <nixpkgs> {}; callPackage ./siduck76-st.nix {}'`
Sorry for any bad code , this was my first time making a package for nixos repos.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136675
base-commit: efcfe3676268c789e78a22b20a94c00227d20bc8
