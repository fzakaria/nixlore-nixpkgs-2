From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Sat, 02 Jan 2021 16:38:06 +0000
Message-ID: <99602.c753495492@nixpkgs.nixlore.dev>
In-Reply-To: <99602@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#issuecomment-753495492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or torch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 99602` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- image_optim

1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build and are new build failure:

- iosevka

75 packages built:

- antora
- bitwarden-cli
- castnow
- create-cycle-app
- emojione
- epgstation
- etcher
- flood
- gtop
- imgbrd-grabber
- joplin
- lessc
- mastodon-bot
- mirakurun
- n8n
- netlify-cli
- parity-ui
- pm2
- postcss-cli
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
- rambox-pro
- redoc-cli
- ripcord
- sage
- sageWithDoc
- slack
- sloc
- styx
- teleprompter
- thelounge
- triton
- twemoji-color-font
- vimPlugins.YouCompleteMe
- vimPlugins.coc-emmet
- vimPlugins.coc-go
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-snippets
- vimPlugins.coc-stylelint
- vimPlugins.coc-tslint
- vimPlugins.coc-tslint-plugin
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- wasm-text-gen
- yaml-language-server
- ycmd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.jupyterhub-systemdspawner.log:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.jupyterhub-systemdspawner.log:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.jupyterhub-systemdspawner.log:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

iosevka timed out.
