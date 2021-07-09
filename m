From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Fri, 09 Jul 2021 05:45:27 +0000
Message-ID: <129697.c876930532@nixpkgs.nixlore.dev>
In-Reply-To: <129697@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#issuecomment-876930532
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129697` at ee9fc091 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- discourse <https://gist.github.com/c3fac1344a2025dd64ca22d1e52ef1a3>
- python39Packages.batchspawner <https://gist.github.com/c75de11559bc28f916eb9f453468748f>
- python39Packages.dockerspawner <https://gist.github.com/edc1b3fe1424bbeca99a9b69d814d83d>
- python39Packages.jupyterhub <https://gist.github.com/decc47ad09f87c592c822b46c8a30962>
- python39Packages.jupyterhub-ldapauthenticator <https://gist.github.com/dfdd49ccd48400441e52691e7e0dd974>
- python39Packages.jupyterhub-systemdspawner <https://gist.github.com/59014705e1c4fa564c4d6f6f32e0657f>
- python39Packages.jupyterhub-tmpauthenticator <https://gist.github.com/b352c7339570901dcd0b3d424abdcf38>
- python39Packages.oauthenticator <https://gist.github.com/9774331f7e67257c765251edbfafe4e9>
- remarkjs <https://gist.github.com/e123f535c3f74f3023fee9ebcacff9b6>
- vimPlugins.coc-imselect <https://gist.github.com/70a84160c35cb5911f6fdba088674016>

  6 packages skipped due to time constraints:

- emojione
- imgbrd-grabber
- iosevka
- lumo
- sage
- sageWithDoc

  122 packages built successfully:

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
- elmPackages.elm-coverage
- elmPackages.elm-doc-preview
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-review
- elmPackages.elm-test
- elmPackages.elm-upgrade
- elmPackages.elm-verify-examples
- elmPackages.elm-xref
- epgstation
- fast-cli
- flood
- fx
- google-clasp
- gtop
- hueadm
- image_optim
- imapnotify
- joplin
- ldgallery
- lessc
- mastodon-bot
- matrix-appservice-irc
- matrix-appservice-slack
- mirakurun
- mx-puppet-discord
- n8n
- netlify-cli
- nixos-install-tools
- nixui
- parity-ui
- pm2
- postcss-cli
- pscid
- pulp
- purescript-psa
- pyright
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- redoc-cli
- shout
- slack
- sloc
- spacegun
- styx
- teams
- teck-programmer
- teleprompter
- thelounge
- timedoctor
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129697` at ee9fc091 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nixui

  3 packages skipped due to time constraints:

- iosevka
- lumo
- remarkjs

  30 packages built successfully:

- airfield
- bat-extras.prettybat
- discourse
- ldgallery
- mx-puppet-discord
- nixos-install-tools
- parity-ui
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
- styx
- teleprompter
- uchiwa
- vimPlugins.YouCompleteMe
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb
- whitebophir
- ycmd
- zerobin
