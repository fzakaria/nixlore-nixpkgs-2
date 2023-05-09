From: "veselyn" <veselyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] vimPlugins: initialize several plugins
Date: Tue, 09 May 2023 17:49:22 +0000
Message-ID: <230917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230917
X-GitHub-Login: veselyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- vimPlugins.vim-lsp-ultisnips: init at 2023-04-07
- vimPlugins.vim-lsp-snippets: init at 2020-01-15
- vimPlugins.vim-lsp-settings: init at 2023-05-05
- vimPlugins.vim-lsp-ale: init at 2021-12-28
- vimPlugins.vim-dim: init at 2021-01-29
- vimPlugins.dash-vim: init at 2017-09-12
- vimPlugins.close-buffers-vim: init at 2020-09-23
- vimPlugins.asyncomplete-ultisnips-vim: init at 2023-01-13
- vimPlugins.asyncomplete-tags-vim: init at 2021-04-29
- vimPlugins.asyncomplete-omni-vim: init at 2018-04-04
- vimPlugins.asyncomplete-file-vim: init at 2022-07-11
- vimPlugins.asyncomplete-buffer-vim: init at 2020-06-26

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230917
base-commit: caa013bd886f00717b8be6417ba221f6202ccbac
