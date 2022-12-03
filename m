From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: init astro at 2.0.6, init create-astro at 2.0.2
Date: Sat, 03 Dec 2022 23:47:00 +0000
Message-ID: <204369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204369
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I added the `astro` and `create-astro` Node packages. These are tools for the [Astro](https://astro.build/) web framework.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Compilation results

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  54 packages built:

- antennas
- balanceofsatoshis
- bitwarden-cli
- code-server
- commitlint
- concurrently
- discourse
- discourseAllPlugins
- emanote
- epgstation
- fast-cli
- gnomeExtensions.pop-shell
- google-clasp
- grafana-image-renderer
- gtop
- imgbrd-grabber
- joplin
- lighthouse
- node2nix
- pm2
- postcss-cli
- pulp
- pyright
- quarto
- redoc-cli
- reveal-md
- shepherd
- shout
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- thelounge
- typescript
- uppy-companion
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-diagnostic
- vimPlugins.coc-explorer
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-metals
- vimPlugins.coc-pyright
- vimPlugins.coc-stylelint
- vimPlugins.coc-toml
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.markdown-preview-nvim
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- wasm-text-gen
- weylus
- wrangler
- ycmd

- ~~`flexoptix-app`'s failure is unrelated (I think #203617 should fix it)~~ (fixed)
- ~~`imgbrd-grabber` should be fixed by #206466~~ (fixed)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204369
base-commit: 9bc1b5c8167918dc45f0c7babe0f95b8b0c10e87
