From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taglib: 1.11.1 -> 1.12
Date: Fri, 14 May 2021 08:16:05 +0000
Message-ID: <122955.c841091903@nixpkgs.nixlore.dev>
In-Reply-To: <122955@nixpkgs.nixlore.dev>
References: <122955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122955#issuecomment-841091903
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122955` at 92f7fe58 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  57 packages marked as broken and skipped:

- gnome.gnome-documents
- hunter
- keyfinder
- libsForQt512.baloo
- libsForQt512.baloo-widgets
- libsForQt512.dolphin
- libsForQt512.dolphin-plugins
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.ffmpegthumbs
- ...

  2 packages failed to build:

- python39Packages.pytaglib <https://gist.github.com/d3ec759f98aa7e16f3428ca8367e18ed>
- taglib_extras <https://gist.github.com/ac31ee4c38a9d5696a74421dfc6dbf63>

  217 packages skipped due to time constraints:

- acoustidFingerprinter
- adapta-gtk-theme
- ahoviewer
- alarm-clock-applet
- aravis
- ardour
- ardour_5
- ario
- baresip
- beets
- ...

  77 packages built successfully:

- audio-recorder
- brasero
- brasero-original
- bubblemail
- chrome-gnome-shell
- cozy
- ezstream
- farstream
- gmrender-resurrect
- gnome-network-displays
- gnome.cheese
- gnome.file-roller
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-sound-recorder
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- orca (gnome.orca)
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- yelp (gnome.yelp)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gscrabble
- gspeech
- gst_all_1.gst-plugins-good
- haskellPackages.taglib
- kazam
- kgx
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt514.kfilemetadata
- libvlc
- lollypop
- mailnag
- mailnagWithPlugins
- mopidy-iris
- mopidy-local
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
- mousai
- nyxt
- onboard
- pantheon.elementary-camera
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pithos
- pympress
- python38Packages.pytaglib
- python38Packages.python-vlc
- python39Packages.python-vlc
- qt-video-wlr
- qutebrowser
- rapid-photo-downloader
- recapp
- spice-gtk
- strawberry
- telepathy-farstream
- uget
- uget-integrator
- virt-manager

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122955` at 92f7fe58 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  55 packages marked as broken and skipped:

- gnome.gnome-documents
- keyfinder
- libsForQt512.baloo
- libsForQt512.baloo-widgets
- libsForQt512.dolphin
- libsForQt512.dolphin-plugins
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.ffmpegthumbs
- libsForQt512.gwenview
- ...

  3 packages failed to build:

- haskellPackages.taglib <https://gist.github.com/f7e86f9a08c611e17a81149a4c260dd0>
- python39Packages.pytaglib <https://gist.github.com/f2207fc62844029b63ec5c400ac5a6dd>
- taglib_extras <https://gist.github.com/aa188c6667c16717775cb949a3807827>

  254 packages skipped due to time constraints:

- acoustidFingerprinter
- adapta-gtk-theme
- ahoviewer
- alarm-clock-applet
- amarok (amarok-kf5)
- aravis
- ardour
- ardour_5
- ario
- audio-recorder
- ...

  86 packages built successfully:

- brasero
- brasero-original
- bubblemail
- chrome-gnome-shell
- cozy
- ezstream
- farstream
- gmrender-resurrect
- gnome-network-displays
- gnome.cheese
- gnome.file-roller
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-sound-recorder
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- orca (gnome.orca)
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- yelp (gnome.yelp)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gscrabble
- gspeech
- gst_all_1.gst-plugins-good
- haruna
- hunter
- kazam
- kgx
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt514.kfilemetadata
- libvlc
- lollypop
- lutris
- lutris-free
- lutris-unwrapped
- mailnag
- mailnagWithPlugins
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-spotify-tunigo
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- mousai
- nyxt
- onboard
- pantheon.elementary-camera
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pithos
- pympress
- python38Packages.pytaglib
- python38Packages.python-vlc
- python39Packages.python-vlc
- qt-video-wlr
- qutebrowser
- rapid-photo-downloader
- recapp
- rubyPackages_3_0.taglib-ruby
- spice-gtk
- strawberry
- taglib
- telepathy-farstream
- transcribe
- uget
- uget-integrator
- virt-manager
- whatsapp-for-linux

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/taglib/default.nix:35:5:
```
   |
35 |     license = with licenses; [ lgpl3 mpl11 ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
