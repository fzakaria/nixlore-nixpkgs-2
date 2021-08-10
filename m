From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomicparsley: 20210617.200601.1ac7c08 -> 20210715.151551.e7ad03a
Date: Tue, 10 Aug 2021 02:32:46 +0000
Message-ID: <133312.c895681418@nixpkgs.nixlore.dev>
In-Reply-To: <133312@nixpkgs.nixlore.dev>
References: <133312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133312#issuecomment-895681418
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133312` at 97f61384 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- plex-mpv-shim

  38 packages built successfully:

- atomicparsley
- botamusique
- catt
- celluloid
- curseradio
- get_iplayer
- haskellPackages.cut-the-crap
- hydrus
- jellyfin-mpv-shim
- jftui
- kodi-cli
- lollypop
- minitube
- mkchromecast
- moodle-dl
- mopidy-youtube
- mpc-qt
- mps-youtube
- mpvScripts.mpv-playlistmanager
- persepolis
- play-with-mpv
- python38Packages.mpv
- python38Packages.pafy
- python38Packages.tubeup
- python38Packages.youtube-dl
- python38Packages.youtube-dl-light
- python39Packages.mpv
- python39Packages.pafy
- python39Packages.tubeup
- youtube-dl (python39Packages.youtube-dl)
- youtube-dl-light (python39Packages.youtube-dl-light)
- qimgv
- somafm-cli
- spotdl
- sublime-music
- tartube
- ytcc
- ytmdl

--------

Result of `nixpkgs-review pr 133312` at 97f61384 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- plex-media-player
- plex-mpv-shim

  42 packages built successfully:

- atomicparsley
- botamusique
- catt
- celluloid
- curseradio
- get_iplayer
- haruna
- haskellPackages.cut-the-crap
- hydrus
- jellyfin-media-player
- jellyfin-mpv-shim
- jftui
- kodi-cli
- lollypop
- minitube
- mkchromecast
- moodle-dl
- mopidy-youtube
- mpc-qt
- mps-youtube
- mpv
- mpvScripts.mpv-playlistmanager
- persepolis
- play-with-mpv
- python38Packages.mpv
- python38Packages.pafy
- python38Packages.tubeup
- python38Packages.youtube-dl
- python38Packages.youtube-dl-light
- python39Packages.mpv
- python39Packages.pafy
- python39Packages.tubeup
- youtube-dl (python39Packages.youtube-dl)
- youtube-dl-light (python39Packages.youtube-dl-light)
- qimgv
- somafm-cli
- spotdl
- sublime-music
- tartube
- ytcc
- ytfzf
- ytmdl

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/video/atomicparsley/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
