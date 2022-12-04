From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Sun, 04 Dec 2022 19:24:50 +0000
Message-ID: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

221103-211eb36ea:  https://github.com/photoprism/photoprism/releases/tag/221103-211eb36ea
221104-20d180b21: https://github.com/photoprism/photoprism/releases/tag/221104-20d180b21
221105-7a295cab4:  https://github.com/photoprism/photoprism/releases/tag/221105-7a295cab4
221116-122ebfb70: https://github.com/photoprism/photoprism/releases/tag/221116-122ebfb70
221117-3268c4de8: https://github.com/photoprism/photoprism/releases/tag/221117-3268c4de8
221118-e58fee0fb: https://github.com/photoprism/photoprism/releases/tag/221118-e58fee0fb

Result of `nixpkgs-review`
```
2 packages marked as broken and skipped:
dat slack-dark

2 packages failed to build:
flexoptix-app imgbrd-grabber

84 packages built:
antora balanceofsatoshis bat-extras.prettybat bitwarden-cli castnow code-server commitlint concurrently create-cycle-app discourse discourseAllPlugins emanote emojione epgstation fast-cli gnomeExtensions.pop-shell google-clasp grafana-image-renderer gtop image_optim joplin lessc mastodon-bot node2nix openmoji-black openmoji-color photoprism pm2 postcss-cli pulp pyright quarto redoc-cli reveal-md slack sloc styx teams theLoungePlugins.plugins.closepms theLoungePlugins.plugins.giphy theLoungePlugins.themes.flat-blue theLoungePlugins.themes.flat-dark theLoungePlugins.themes.new-morning theLoungePlugins.themes.new-morning-compact thelounge typescript uppy-companion vimPlugins.YouCompleteMe vimPlugins.coc-clangd vimPlugins.coc-diagnostic vimPlugins.coc-git vimPlugins.coc-haxe vimPlugins.coc-html vimPlugins.coc-java vimPlugins.coc-json vimPlugins.coc-lists vimPlugins.coc-metals vimPlugins.coc-pairs vimPlugins.coc-prettier vimPlugins.coc-pyright vimPlugins.coc-rust-analyzer vimPlugins.coc-sh vimPlugins.coc-snippets vimPlugins.coc-spell-checker vimPlugins.coc-sqlfluff vimPlugins.coc-stylelint vimPlugins.coc-tsserver vimPlugins.coc-vetur vimPlugins.coc-vimlsp vimPlugins.markdown-preview-nvim vscode vscode-extensions.matklad.rust-analyzer vscode-extensions.ms-python.vscode-pylance vscode-fhs vscode-with-extensions vscodium vscodium-fhs wasm-text-gen weylus whalebird wrangler yaml-language-server ycmd zx
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204521
base-commit: 1a355ae7514c8095a19c296883f4465c84152cec
