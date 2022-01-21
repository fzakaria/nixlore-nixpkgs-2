From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antennas: unstable-2021-01-21 -> 4.1.0
Date: Fri, 21 Jan 2022 00:06:04 +0000
Message-ID: <155560.c1018035306@nixpkgs.nixlore.dev>
In-Reply-To: <155560@nixpkgs.nixlore.dev>
References: <155560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155560#issuecomment-1018035306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 155560` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- hyperspace-cli
- teleprompter
- timedoctor

  7 packages failed to build and already failed to build on hydra master:

- python310Packages.batchspawner: log was empty
- python310Packages.dockerspawner: log was empty
- python310Packages.jupyterhub: log was empty
- python310Packages.jupyterhub-ldapauthenticator: log was empty
- python310Packages.jupyterhub-systemdspawner: log was empty
- python310Packages.jupyterhub-tmpauthenticator: log was empty
- python310Packages.oauthenticator: log was empty

  6 packages failed to build and are new build failures:

- antennas: plain log <https://termbin.com/ec5m>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7d6086d1579c0a51d7e58f9a13400ea0/raw/index.html>
- balanceofsatoshis: log was empty
- flexoptix-app: log was empty
- iosevka: log was empty
- joplin: log was empty
- odoo: log was empty

63 packages built:

- antora
- bitwarden-cli
- castnow
- code-server
- commitlint
- concurrently
- create-cycle-app
- deltachat-desktop
- epgstation
- fast-cli
- gtop
- lessc
- mastodon-bot
- pm2
- postcss-cli
- pulp
- pyright
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- reveal-md
- shepherd
- shout
- slack
- sloc
- styx
- teams
- thelounge
- triton
- vimPlugins.coc-clangd
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-json
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.coc-yaml
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wasm-text-gen
- whalebird
- yaml-language-server
- zx
