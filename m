From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.svelte-language-server: init at 0.12.9
Date: Thu, 11 Feb 2021 23:47:47 +0000
Message-ID: <112826.c777871267@nixpkgs.nixlore.dev>
In-Reply-To: <112826@nixpkgs.nixlore.dev>
References: <112826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112826#issuecomment-777871267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112826` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build and are new build failure:

- netlify-cli: log https://termbin.com/wuhy <https://termbin.com/wuhy>

57 packages built:

- antora
- bitwarden-cli
- castnow
- create-cycle-app
- epgstation
- fast-cli
- flood
- imgbrd-grabber
- joplin
- lessc
- mastodon-bot
- mirakurun
- pm2
- postcss-cli
- pulp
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
- sloc
- styx
- thelounge
- vimPlugins.YouCompleteMe
- vimPlugins.coc-git
- vimPlugins.coc-html
- vimPlugins.coc-json
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- wasm-text-gen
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

python38Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

ycmd:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/nix/store/vm8blz7g2azjzlj2cgfridjk2mmgr5r1-ycmd-2020-02-22/lib/ycmd/ycmd/__main__.py' doesn't match anything in file '/nix/store/vm8blz7g2azjzlj2cgfridjk2mmgr5r1-ycmd-2020-02-22/lib/ycmd/ycmd/__main__.py'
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
