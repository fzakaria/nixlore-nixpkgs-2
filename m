From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libmbim: 1.24.8 -> 1.26.0
Date: Mon, 02 Aug 2021 20:13:51 +0000
Message-ID: <132447.c891302464@nixpkgs.nixlore.dev>
In-Reply-To: <132447@nixpkgs.nixlore.dev>
References: <132447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132447#issuecomment-891302464
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132447` at 38cdd5fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  1 package failed to build:

- libsForQt512.modemmanager-qt <https://gist.github.com/4f160f5752385d533837091b20f47e47>

  388 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  15 packages built successfully:

- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- networkmanagerapplet (gnome.networkmanagerapplet)
- libmbim
- libnma
- libproxy
- libqmi
- libsForQt5.modemmanager-qt (libsForQt515.modemmanager-qt ,plasma5Packages.modemmanager-qt)
- libsForQt514.modemmanager-qt
- modemmanager
- networkmanager
- pantheon.elementary-settings-daemon
- purple-mm-sms

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132447` at 38cdd5fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  1 package failed to build:

- libsForQt512.modemmanager-qt <https://gist.github.com/12dc227cee75d1e77aad58ecd3aaeb61>

  465 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- ...

  15 packages built successfully:

- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- networkmanagerapplet (gnome.networkmanagerapplet)
- libmbim
- libnma
- libproxy
- libqmi
- libsForQt5.modemmanager-qt (libsForQt515.modemmanager-qt ,plasma5Packages.modemmanager-qt)
- libsForQt514.modemmanager-qt
- modemmanager
- networkmanager
- pantheon.elementary-settings-daemon
- purple-mm-sms

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libmbim/default.nix:43:3:
```
   |
43 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libmbim/default.nix:47:5:
```
   |
47 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
