From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Wed, 03 Feb 2021 17:50:21 +0000
Message-ID: <110813.c772698858@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-772698858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110813` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- image_optim
- remarkjs
- vimPlugins.coc-imselect

1 package blacklisted:

- tests.writers

  1 package failed to build and are new build failure:

- vscode-extensions.vadimcn.vscode-lldb: log was empty

114 packages built:

- airfield
- antora
- base16-builder
- bat-extras.prettybat
- bitwarden-cli
- castnow
- create-cycle-app
- cryptpad
- emojione
- epgstation
- etcher
- fast-cli
- flood
- fx
- google-clasp
- gtop
- hueadm
- imapnotify
- imgbrd-grabber
- joplin
- ldgallery
- lessc
- mastodon-bot
- matrix-appservice-slack
- mirakurun
- n8n
- netlify-cli
- newman
- nixui
- parity-ui
- pm2
- postcss-cli
- pscid
- pulp
- purescript-psa
- python37Packages.batchspawner
- python37Packages.dockerspawner
- python37Packages.jupyterhub
- python37Packages.jupyterhub-ldapauthenticator
- python37Packages.jupyterhub-systemdspawner
- python37Packages.jupyterhub-tmpauthenticator
- python37Packages.oauthenticator
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- ripcord
- shout
- slack
- sloc
- spacegun
- styx
- teleprompter
- thelounge
- triton
- twemoji-color-font
- uchiwa
- vimPlugins.YouCompleteMe
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-tslint
- vimPlugins.coc-tslint-plugin
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- whitebophir
- wring
- yaml-language-server
- ycmd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.jupyterhub-systemdspawner:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.jupyterhub-systemdspawner:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.jupyterhub-systemdspawner:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

ycmd:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/nix/store/p35vawy3d8ghgbqncksl9d8dqv47p5wk-ycmd-2020-02-22/lib/ycmd/ycmd/__main__.py' doesn't match anything in file '/nix/store/p35vawy3d8ghgbqncksl9d8dqv47p5wk-ycmd-2020-02-22/lib/ycmd/ycmd/__main__.py'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/ycmd/default.nix:96:5:
```
   |
96 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: missing-phase-hooks
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/ycmd/default.nix:26:3:
```
   |
26 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/ycmd/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
