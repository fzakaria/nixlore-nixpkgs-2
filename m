From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Sat, 17 Jul 2021 20:24:16 +0000
Message-ID: <129697.c881955439@nixpkgs.nixlore.dev>
In-Reply-To: <129697@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#issuecomment-881955439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- remarkjs
- vimPlugins.coc-imselect

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.writers

  7 packages failed to build and already failed to build on hydra master:

- python38Packages.batchspawner: log was empty
- python38Packages.dockerspawner: log was empty
- python38Packages.jupyterhub: log was empty
- python38Packages.jupyterhub-ldapauthenticator: log was empty
- python38Packages.jupyterhub-systemdspawner: log was empty
- python38Packages.jupyterhub-tmpauthenticator: log was empty
- python38Packages.oauthenticator: log was empty

  13 packages failed to build and are new build failures:

- discourse: log was empty
- elmPackages.elm-coverage: log was empty
- elmPackages.elm-verify-examples: log was empty
- fast-cli: log was empty
- image_optim: log was empty
- iosevka: log was empty
- ldgallery: log was empty
- lumo: log was empty
- nixos-install-tools: log was empty
- sage: log was empty
- sageWithDoc: log was empty
- styx: log was empty
- timedoctor: log was empty

116 packages built:

- airfield
- antora
- balanceofsatoshis
- base16-builder
- bat-extras.prettybat
- bitwarden-cli
- castnow
- create-cycle-app
- cryptpad
- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-doc-preview
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-review
- elmPackages.elm-test
- elmPackages.elm-upgrade
- elmPackages.elm-xref
- emojione
- epgstation
- flood
- fx
- google-clasp
- gtop
- hueadm
- imapnotify
- imgbrd-grabber
- joplin
- lessc
- mastodon-bot
- matrix-appservice-irc
- matrix-appservice-slack
- mirakurun
- mx-puppet-discord
- n8n
- netlify-cli
- nixui
- parity-ui
- pm2
- postcss-cli
- pscid
- pulp
- purescript-psa
- pyright
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- shout
- slack
- sloc
- spacegun
- teams
- teck-programmer
- teleprompter
- thelounge
- triton
- uchiwa
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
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
- vimPlugins.coc-pyright
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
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
- vscode-extensions.vadimcn.vscode-lldb
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- whitebophir
- wring
- yaml-language-server
- ycmd
- zerobin

---

failures are unrelated due to paralism and webkit timing out.
