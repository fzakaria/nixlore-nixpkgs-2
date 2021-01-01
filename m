From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Fri, 01 Jan 2021 22:35:40 +0000
Message-ID: <99602.c753398055@nixpkgs.nixlore.dev>
In-Reply-To: <99602@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#issuecomment-753398055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99602` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- iosevka
- lumo

  25 packages built:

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
- styx
- vimPlugins.YouCompleteMe
- vscode-extensions.matklad.rust-analyzer
- ycmd

iosevka:
```
building
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! iosevka@3.7.1 build: `verda -f verdafile.js "--jCmd=4" "ttf::iosevka"`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the iosevka@3.7.1 build script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
```
