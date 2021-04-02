From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Fri, 02 Apr 2021 23:43:10 +0000
Message-ID: <118365.c812756255@nixpkgs.nixlore.dev>
In-Reply-To: <118365@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#issuecomment-812756255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118365` at 0b954102 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  504 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- apostrophe
- aqemu
- asymptote
- belle-sip
- ...

  2 packages failed to build:

- gupnp-igd <https://gist.github.com/19c4829a379afa1c8e542e7b33f2f0f0>
- libnice <https://gist.github.com/05b830c01b720e227e9c63595e42e721>

  2906 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- R
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- adoptopenjdk-hotspot-bin-15
- adoptopenjdk-hotspot-bin-16
- ...

  28 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appgate-sdp
- czkawka
- geoclue2
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnome3.gnome-desktop (gnome3.gnome_desktop)
- gnome3.gnome-session-ctl
- gtk3 (gnome3.gtk ,gtk3-x11)
- tracker (gnome3.tracker)
- gssdp
- gtkspell3
- gupnp
- libcanberra-gtk3
- libdbusmenu-gtk3
- libproxy
- libwnck3
- mpdevil
- networkmanager
- nice-dcv-client
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- prs
- stoken
- usbview
- vscode
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118365` at 0b954102 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  476 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ...

  3 packages failed to build:

- bitwig-studio <https://gist.github.com/fc9c7ce7288286bdee402bb06f27cfc9> (bitwig-studio3)
- gupnp-igd <https://gist.github.com/8112feb372438b9502271127fc8415f1>
- libnice <https://gist.github.com/16c8475de978df2bd707672b81ed7b3e>

  3531 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- Sylk
- _1password-gui
- abcl
- abiword
- adapta-gtk-theme
- ...

  43 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appgate-sdp
- azuredatastudio
- bluejeans-gui
- czkawka
- enpass
- exodus
- geoclue2
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnome3.gnome-desktop (gnome3.gnome_desktop)
- gnome3.gnome-session-ctl
- gtk3 (gnome3.gtk ,gtk3-x11)
- tracker (gnome3.tracker)
- gnome3.zenity
- gssdp
- gtkspell3
- gupnp
- hubstaff
- libappindicator (libappindicator-gtk3)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libproxy
- libwnck3
- mpdevil
- networkmanager
- nice-dcv-client
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- postman
- prs
- rofi
- signumone-ks
- stoken
- teams
- upwork
- usbview
- vivaldi
- vscode
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/tracker/default.nix:42:5:
```
   |
42 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/tracker/default.nix:46:5:
```
   |
46 |     ./fix-docs.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
