From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2021.03.14 -> 2021.03.25
Date: Wed, 24 Mar 2021 21:13:23 +0000
Message-ID: <117515.c806189933@nixpkgs.nixlore.dev>
In-Reply-To: <117515@nixpkgs.nixlore.dev>
References: <117515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117515#issuecomment-806189933
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117515` at 2226668e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- plex-mpv-shim

  31 packages built successfully:

- botamusique
- catt
- celluloid
- curseradio
- haskellPackages.cut-the-crap
- hydrus
- jellyfin-mpv-shim
- jftui
- kodi-cli
- lollypop
- minitube
- mkchromecast
- mopidy-youtube
- mpc-qt
- mps-youtube
- persepolis
- python38Packages.mpv
- python38Packages.pafy
- python38Packages.tubeup
- youtube-dl (python38Packages.youtube-dl)
- youtube-dl-light (python38Packages.youtube-dl-light)
- python39Packages.mpv
- python39Packages.pafy
- python39Packages.tubeup
- python39Packages.youtube-dl
- python39Packages.youtube-dl-light
- qimgv
- somafm-cli
- sublime-music
- tartube
- ytcc

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/youtube-dl/default.nix:57:0:
```
   |
57 |     description = "Command-line tool to download videos from YouTube.com and other sites";
   | ^
```
--------

Result of `nixpkgs-review pr 117515` at 2226668e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- plex-media-player
- plex-mpv-shim

  33 packages built successfully:

- botamusique
- catt
- celluloid
- curseradio
- haskellPackages.cut-the-crap
- hydrus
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
- python38Packages.mpv
- python38Packages.pafy
- python38Packages.tubeup
- youtube-dl (python38Packages.youtube-dl)
- youtube-dl-light (python38Packages.youtube-dl-light)
- python39Packages.mpv
- python39Packages.pafy
- python39Packages.tubeup
- python39Packages.youtube-dl
- python39Packages.youtube-dl-light
- qimgv
- somafm-cli
- sublime-music
- tartube
- ytcc
- ytfzf

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/youtube-dl/default.nix:57:0:
```
   |
57 |     description = "Command-line tool to download videos from YouTube.com and other sites";
   | ^
```
