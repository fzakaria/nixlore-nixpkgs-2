From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Tue, 18 Jul 2023 09:53:14 +0000
Message-ID: <244007.c1639906683@nixpkgs.nixlore.dev>
In-Reply-To: <244007@nixpkgs.nixlore.dev>
References: <244007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244007#issuecomment-1639906683
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with `nixpkgs-review`, building `graphite-cli` fails on aarch64-linux because there are no pre-built binaries for the native addon in `node-canvas` and building it from sources fails with
```
nix/store/7i6cwyqk037k95xa2c1cvd1dx1zchkkx-bash-5.2-p15/bin/sh: line 1: pkg-config: command not found
```
Result of `nixpkgs-review pr 244007` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages marked as broken and skipped:

- code-server
- coder
- discourse
- discourseAllPlugins
- mx-puppet-discord
- odoo
- odoo.dist
- python310Packages.batchspawner
- python310Packages.batchspawner.dist
- python310Packages.dockerspawner
- python310Packages.dockerspawner.dist
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-ldapauthenticator.dist
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-systemdspawner.dist
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterhub-tmpauthenticator.dist
- python310Packages.jupyterhub.dist
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python310Packages.oauthenticator
- python310Packages.oauthenticator.dist
- python311Packages.batchspawner
- python311Packages.batchspawner.dist
- python311Packages.dockerspawner
- python311Packages.dockerspawner.dist
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-ldapauthenticator.dist
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-systemdspawner.dist
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterhub-tmpauthenticator.dist
- python311Packages.jupyterhub.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python311Packages.oauthenticator
- python311Packages.oauthenticator.dist
- teleprompter
- whalebird

  1 package failed to build:

- graphite-cli

  61 packages built:

- balanceofsatoshis
- bitwarden-cli
- castnow
- commitlint
- create-cycle-app
- emacsPackages.lsp-bridge
- emanote
- emanote.data
- fast-cli
- flood
- gtop
- haskellPackages.emanote
- haskellPackages.emanote.data
- haskellPackages.emanote.doc
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- jellyseerr
- joplin
- lessc
- lighthouse
- lv_img_conv
- n8n
- node2nix
- nodehun
- openmoji-black
- openmoji-color
- pm2
- postcss-cli
- pot
- pscid
- pulsar
- pyright
- redoc-cli
- reveal-md
- styx
- styx.lib
- styx.themes
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- uppy-companion
- vimPlugins.coc-clangd
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-pyright
- vimPlugins.coc-sh
- vimPlugins.coc-spell-checker
- vimPlugins.coc-stylelint
- vimPlugins.coc-tslint
- vimPlugins.coc-vetur
- vimPlugins.markdown-preview-nvim
- vscode
- vscode-extensions.rust-lang.rust-analyzer
- vscode-fhs
- vscode-langservers-extracted
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wasm-text-gen
- wrangler
