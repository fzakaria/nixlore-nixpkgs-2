From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {id3lib,game-music-emu,mpd,a52dec,yabai,handbrake,cmus}: fix on aarch64-darwin
Date: Wed, 15 Sep 2021 02:58:50 +0000
Message-ID: <137942.c919658898@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942#issuecomment-919658898
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137942` at 9d82782a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- obs-studio-plugins.obs-ndi
- odpdown
- termplay

  9 packages failed to build:

- arcan.arcan <https://gist.github.com/290757ec3f3a6c284c7bc804e01094b4>
- arcan.xarcan <https://gist.github.com/8129f1e0dc72e6979219b98c1941e9b5>
- libvlc <https://gist.github.com/d9cbeebfe1ba5fc3c21442bfab8c3685>
- pympress <https://gist.github.com/b1eb733fb41142162a6351cc64372f84>
- python38Packages.python-vlc <https://gist.github.com/b5844615bd38b48c4e4b812e790d3c42>
- python39Packages.python-vlc <https://gist.github.com/30df0098cdce540b92aeb18f88a8fdd2>
- reaper <https://gist.github.com/2bdd049324e1c48c4b6d7f73375fe527>
- vlc <https://gist.github.com/9fa7ff4cc6097e5b8c4340b69fa66004> (vlc_qt5)
- zdoom <https://gist.github.com/f1ef746055738001661b1b02e89f858b>

  80 packages skipped due to time constraints:

- MIDIVisualizer
- alarm-clock-applet
- audio-recorder
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- byzanz
- clementine
- denemo
- ...

  39 packages built successfully:

- ffmpeg-full (arcan.ffmpeg)
- brasero
- brasero-original
- corrscope
- cozy
- eolie
- gmrender-resurrect
- gnome.cheese
- gnome.totem
- gscrabble
- gst_all_1.gst-plugins-ugly
- handbrake
- imagination
- liba52
- lollypop
- mopidy-iris
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- mpd
- mpd-small
- pithos
- printrun
- python38Packages.moderngl-window
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pyglet
- python39Packages.pytmx
- qt-video-wlr
- rpiplay

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/liba52/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/liba52/default.nix:21:5:
```
   |
21 |     ./no-always-inline.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/liba52/default.nix:20:5:
```
   |
20 |     ./no-disable-pic.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137942` at 717c5c6c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- termplay

  200 packages skipped due to time constraints:

- MIDIVisualizer
- Sylk
- alarm-clock-applet
- altair
- anki-bin
- anytype
- appimage-run
- apple-music-electron
- arcan.all-wrapped
- arcan.arcan
- ...

  17 packages built successfully:

- ffmpeg-full (arcan.ffmpeg)
- brasero
- brasero-original
- cinelerra
- gst_all_1.gst-plugins-ugly
- handbrake
- imagination
- liba52
- libvlc
- mpd
- mpd-small
- reaper
- restream
- rpiplay
- transcribe
- vlc (vlc_qt5)
- zdoom

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/liba52/default.nix:20:5:
```
   |
20 |     ./no-disable-pic.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/liba52/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/liba52/default.nix:21:5:
```
   |
21 |     ./no-always-inline.patch
   |     ^
```
