From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.12.31 -> 2021.01.03
Date: Mon, 04 Jan 2021 02:28:57 +0000
Message-ID: <108281.c753725000@nixpkgs.nixlore.dev>
In-Reply-To: <108281@nixpkgs.nixlore.dev>
References: <108281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108281#issuecomment-753725000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108281` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- plex-media-player: log was empty

34 packages built:

- catt
- celluloid
- curseradio
- haskellPackages.cut-the-crap
- jellyfin-mpv-shim
- jftui
- kodi-cli
- lollypop
- minitube
- mkchromecast
- mopidy-youtube
- mpc-qt
- mps-youtube
- mpv
- persepolis
- plex-mpv-shim
- python37Packages.mpv
- python37Packages.pafy
- python37Packages.youtube-dl
- python37Packages.youtube-dl-light
- python38Packages.mpv
- python38Packages.pafy
- youtube-dl (python38Packages.youtube-dl)
- youtube-dl-light (python38Packages.youtube-dl-light)
- python39Packages.mpv
- python39Packages.pafy
- python39Packages.youtube-dl
- python39Packages.youtube-dl-light
- qimgv
- somafm-cli
- sublime-music
- tartube
- tuijam
- ytcc

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

jellyfin-mpv-shim:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

plex-mpv-shim:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

sublime-music:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
