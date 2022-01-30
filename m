From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osmtogeojson: init at 3.0.0-beta.4
Date: Sun, 30 Jan 2022 12:01:03 +0000
Message-ID: <157391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157391
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`osmtogeojson` was not packaged.

3 packages do not build, but they were broken before this patch.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- hyperspace-cli
- timedoctor

  3 packages failed to build:

- theLoungePlugins.plugins.closepms
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark

  43 packages built:

- antennas
- antora
- balanceofsatoshis
- castnow
- commitlint
- create-cycle-app
- deltachat-desktop
- discourse
- discourseAllPlugins
- epgstation
- fast-cli
- flexoptix-app
- gtop
- joplin
- lessc
- lumo
- mastodon-bot
- pm2
- postcss-cli
- pyright
- redoc-cli
- reveal-md
- shepherd
- slack
- styx
- teams
- thelounge
- vimPlugins.coc-explorer
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-stylelint
- vimPlugins.coc-vetur
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- whalebird
- zerobin

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157391
base-commit: 180be3e2b7ec82fab523a3b132fee63c05145c30
