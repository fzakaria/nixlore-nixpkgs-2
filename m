From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: fix build on Darwin
Date: Wed, 16 Feb 2022 02:18:55 +0000
Message-ID: <160252.c1041023884@nixpkgs.nixlore.dev>
In-Reply-To: <160252@nixpkgs.nixlore.dev>
References: <160252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041023884
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160252` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- balsa
- birdfont
- font-manager
- gnome-podcasts
- gnvim
- gnvim-unwrapped
- kicad
- kicad-small
- kicad-unstable
- kicad-unstable-small
- lispPackages.cl-webkit2
- lispPackages.nyxt
- luakit
- mopidy-musicbox-webclient
- newsflash
- pdfpc
- python310Packages.kicad
- python310Packages.wxPython_4_1
- python39Packages.kicad
- python39Packages.wxPython_4_1
- qutebrowser
- rednotebook
- sayonara
- setzer
- timeline
- webkitgtk
- webkitgtk_4_1
- wike

  24 packages failed to build:

- gssdp-tools
- mopidy
- mopidy-iris
- mopidy-jellyfin
- mopidy-local
- mopidy-moped
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-muse
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- mopidy-ytmusic
- netease-cloud-music-gtk
- pithos
- python310Packages.kivy
- python39Packages.kivy
- rpiplay
- termplay

  6 packages built:

- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gtk4
- gtksourceview5
- wrapGAppsHook4
