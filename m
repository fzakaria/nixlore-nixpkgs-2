From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] GNOME 40: more updates
Date: Fri, 14 May 2021 16:38:07 +0000
Message-ID: <122997.c841360080@nixpkgs.nixlore.dev>
In-Reply-To: <122997@nixpkgs.nixlore.dev>
References: <122997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122997#issuecomment-841360080
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122997` at 8522540b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnome.gnome-todo <https://gist.github.com/4a51fff3f23c4543c838fbd9168d7e05>
- libadwaita <https://gist.github.com/f03173cfeadbdc5d2c2bf09cc82d3b07>

  3 packages skipped due to time constraints:

- authenticator
- dropbox-cli
- gtkmm4

  47 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- dfeet
- epiphany (gnome.epiphany)
- fcitx5-gtk
- fcitx5-with-addons
- gcolor3
- gnome-builder
- gnome-connections
- gnome-hexgl
- gnome.eog
- gnome.file-roller
- gnome.gnome-calendar
- gnome.gnome-chess
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-remote-desktop
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.gpaste
- gnome.mutter
- gnome.nautilus
- gnome.nautilus-python
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- graphene
- gthree
- gtk-frdp
- gtk4
- gtksourceview5
- kgx
- libportal
- megapixels
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- phoc
- phosh
- vala-language-server
- wrapGAppsHook4
- xdg-desktop-portal
- xdg-desktop-portal-gtk

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/apps/gnome-calendar/default.nix:81:5:
```
   |
81 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/gnome/apps/gnome-todo/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122997` at 8522540b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnome.gnome-todo <https://gist.github.com/5e19d11203f5d24d4b3bed5dfed45bb2>
- libadwaita <https://gist.github.com/1b54d1907d1defc0bd95fbd3bb9367b0>

  1 package skipped due to time constraints:

- gtkmm4

  43 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- dfeet
- epiphany (gnome.epiphany)
- fcitx5-gtk
- fcitx5-with-addons
- gcolor3
- gnome-builder
- gnome-connections
- gnome-hexgl
- gnome.eog
- gnome.file-roller
- gnome.gnome-calendar
- gnome.gnome-chess
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-remote-desktop
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.gpaste
- gnome.mutter
- gnome.nautilus
- gnome.nautilus-python
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- graphene
- gthree
- gtk-frdp
- gtk4
- gtksourceview5
- kgx
- libportal
- megapixels
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- phoc
- phosh
- vala-language-server
- xdg-desktop-portal
- xdg-desktop-portal-gtk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
