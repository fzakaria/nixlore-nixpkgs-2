From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust-analyzer: 2021-09-20 -> 2021-10-25 and fix build
Date: Mon, 25 Oct 2021 18:30:30 +0000
Message-ID: <142851.c951192353@nixpkgs.nixlore.dev>
In-Reply-To: <142851@nixpkgs.nixlore.dev>
References: <142851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142851#issuecomment-951192353
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` result on `x86_64-linux`:
```
64 packages updated:
balanceofsatoshis (11.6.2 → 11.7.2) bitwarden-cli castnow code codium create-cycle-app deltachat-desktop deltachat-desktop EPGStation fast-cli flexoptix-app gtop iosevka joplin lumo mastodon-bot parity-ui pm2 postcss-cli pulp pyright (1.1.178 → 1.1.181) python3.8-batchspawner python3.8-dockerspawner python3.8-jupyterhub python3.8-jupyterhub-ldapauthenticator python3.8-jupyterhub-systemdspawner python3.8-jupyterhub-tmpauthenticator python3.8-oauthenticator python3.9-batchspawner python3.9-dockerspawner python3.9-jupyterhub python3.9-jupyterhub-ldapauthenticator python3.9-jupyterhub-systemdspawner python3.9-jupyterhub-tmpauthenticator python3.9-oauthenticator redoc-cli rust-analyzer (2021-09-20 → 2021-10-25) rust-analyzer-unwrapped (2021-09-20 → 2021-10-25) slack slack teams teleprompter thelounge timedoctor vimPlugins.coc-explorer (0.19.0 → 0.19.1) vimplugin-coc-json vimplugin-coc-metals vimplugin-coc-prettier vimPlugins.coc-pyright (1.1.177 → 1.1.181) vimPlugins.coc-rust-analyzer (0.53.0 → 0.54.0) vimplugin-coc-stylelint vimplugin-coc-vetur vscode vscode-extension-MS-python-vscode-pylance vscode-extensions.matklad.rust-analyzer (0.2.751 → 0.2.792) vscode-extension-vadimcn-vscode-lldb vscode-with-extensions vscodium yaml-language-server zx _at_antora_slash_cli _at_commitlint_slash_cli _at_hyperspace_slash_cli _at_nerdwallet_slash_shepherd

2 packages marked as broken and skipped:
hyperspace-cli timedoctor

60 packages built:
antora balanceofsatoshis bitwarden-cli castnow commitlint create-cycle-app deltachat-desktop epgstation fast-cli flexoptix-app gtop iosevka joplin lumo mastodon-bot parity-ui pm2 postcss-cli pulp pyright python38Packages.batchspawner python38Packages.dockerspawner python38Packages.jupyterhub python38Packages.jupyterhub-ldapauthenticator python38Packages.jupyterhub-systemdspawner python38Packages.jupyterhub-tmpauthenticator python38Packages.oauthenticator python39Packages.batchspawner python39Packages.dockerspawner python39Packages.jupyterhub python39Packages.jupyterhub-ldapauthenticator python39Packages.jupyterhub-systemdspawner python39Packages.jupyterhub-tmpauthenticator python39Packages.oauthenticator redoc-cli rust-analyzer rust-analyzer-unwrapped shepherd slack teams teleprompter thelounge vimPlugins.coc-explorer vimPlugins.coc-json vimPlugins.coc-metals vimPlugins.coc-prettier vimPlugins.coc-pyright vimPlugins.coc-rust-analyzer vimPlugins.coc-stylelint vimPlugins.coc-vetur vscode vscode-extensions.matklad.rust-analyzer vscode-extensions.ms-python.vscode-pylance vscode-extensions.vadimcn.vscode-lldb vscode-fhs vscode-with-extensions vscodium vscodium-fhs yaml-language-server zx

error: Package ‘flexoptix-app-5.11.0’ in /home/oxa/.cache/nixpkgs-review/rev-5a7be88002748e64638269db396fc96939f592e6/nixpkgs/pkgs/tools/misc/flexoptix-app/default.nix:51 has an unfree license (‘unfree’), refusing to evaluate.
```

Note that `hyperspace-cli` and `timedoctor` already failed to build on master, so I marked them as broken in this PR.
