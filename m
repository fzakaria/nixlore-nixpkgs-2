From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngquant: 2.12.5 -> 2.14.1
Date: Sun, 02 May 2021 05:20:43 +0000
Message-ID: <121470.c830745125@nixpkgs.nixlore.dev>
In-Reply-To: <121470@nixpkgs.nixlore.dev>
References: <121470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121470#issuecomment-830745125
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121470` at 853e540b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-documents
- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/14526693afa8a45c2b31282179bc1c05>

  3 packages skipped due to time constraints:

- empathy (gnome3.empathy)
- noto-fonts-emoji
- ocrmypdf

  60 packages built successfully:

- akira-unstable
- apostrophe
- appstream-glib
- banking
- calls
- celluloid
- cozy
- drawing
- envelope
- feedreader
- flatpak
- flatpak-builder
- germinal
- gnome-builder
- gnome-connections
- gnome-firmware-updater
- gnome-multi-writer
- gnome-network-displays
- gnome-passwordsafe
- gnome-tour
- gnome3.aisleriot
- gnome3.cheese
- gnome3.devhelp
- gnome3.geary
- gnome3.gnome-boxes
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-dictionary
- gnome3.gnome-initial-setup
- gnome3.gnome-klotski
- gnome3.gnome-music
- gnome3.gnome-screenshot
- gnome3.gnome-software
- gnome3.gpaste
- gnome3.lightsoff
- gnome3.polari
- gnome3.pomodoro
- ibus-engines.hangul
- kgx
- kooha
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- lollypop
- malcontent-ui
- mousai
- pantheon.elementary-calendar
- pantheon.sideload
- parlatype
- peek
- phosh
- piper
- pithos
- pngquant
- portfolio-filemanager
- setzer
- tangram
- transmission-remote-gtk
- vala-language-server
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- zathura

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121470` at 853e540b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-documents
- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/42437a795d6c5cc7cbef49d06a0e75b4>

  4 packages skipped due to time constraints:

- gnome3.aisleriot
- noto-fonts-emoji
- ocrmypdf
- twitter-color-emoji

  62 packages built successfully:

- akira-unstable
- apostrophe
- appstream-glib
- banking
- bottles
- calls
- celluloid
- cozy
- drawing
- empathy (gnome3.empathy)
- envelope
- feedreader
- flatpak
- flatpak-builder
- germinal
- gnome-builder
- gnome-connections
- gnome-firmware-updater
- gnome-multi-writer
- gnome-network-displays
- gnome-passwordsafe
- gnome-tour
- gnome3.cheese
- gnome3.devhelp
- gnome3.geary
- gnome3.gnome-boxes
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-dictionary
- gnome3.gnome-initial-setup
- gnome3.gnome-klotski
- gnome3.gnome-music
- gnome3.gnome-screenshot
- gnome3.gnome-software
- gnome3.gpaste
- gnome3.lightsoff
- gnome3.polari
- gnome3.pomodoro
- ibus-engines.hangul
- image_optim
- kgx
- kooha
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- lollypop
- malcontent-ui
- mousai
- pantheon.elementary-calendar
- pantheon.sideload
- parlatype
- peek
- phosh
- piper
- pithos
- pngquant
- portfolio-filemanager
- setzer
- tangram
- transmission-remote-gtk
- vala-language-server
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- zathura

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/pngquant/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
