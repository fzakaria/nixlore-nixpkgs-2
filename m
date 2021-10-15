From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] GNOME: more updates
Date: Fri, 15 Oct 2021 02:18:37 +0000
Message-ID: <141693.c943930379@nixpkgs.nixlore.dev>
In-Reply-To: <141693@nixpkgs.nixlore.dev>
References: <141693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141693#issuecomment-943930379
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141693` at 8960ed15 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ilixi <https://gist.github.com/01faf7728c262a53930b934a53ea792b>
- synfigstudio <https://gist.github.com/d9c6a45f1660c21beff9a601f659d729>

  342 packages skipped due to time constraints:

- adapta-gtk-theme
- ahoviewer
- ams-lv2
- arc-theme
- ardour
- artyFX
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  57 packages built successfully:

- adriconf
- aj-snapshot
- atkmm (gnome2.atkmm)
- atkmm_2_36
- bamf
- cairomm
- clipster
- dockbarx
- evince (gnome.evince)
- faust2jack
- faust2jaqt
- faustPhysicalModeling
- faustStk
- ffado (libffado)
- gexiv2 (gnome.gexiv2)
- glibmm (gnome2.glibmm)
- glibmm_2_68
- gnome-connections
- grilo (gnome.grilo)
- grilo-plugins (gnome.grilo-plugins)
- gtkmm3 (gnome.gtkmm)
- gtksourceviewmm (gnome.gtksourceviewmm)
- gucharmap (gnome.gucharmap)
- libgda (gnome.libgda)
- orca (gnome.orca)
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- yelp-tools (gnome.yelp-tools)
- pangomm (gnome2.pangomm)
- goocanvasmm2
- gst_all_1.gstreamermm
- gthumb
- gtk-frdp
- gtksourceviewmm4
- jack2
- libgdamm
- libsigcxx
- libwnck
- libxmlxx
- libxmlxx3
- pantheon.elementary-dock
- pantheon.elementary-gsettings-schemas
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pdfchain
- shutter
- tuxguitar

  7 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/goocanvasmm/default.nix:29:5:
```
   |
29 |     license = licenses.lgpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/goocanvasmm/default.nix:30:5:
```
   |
30 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libsigcxx/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/misc/yelp-tools/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/orca/default.nix:47:5:
```
   |
47 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtksourceviewmm/4.x.nix:27:5:
```
   |
27 |     license = licenses.lgpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/atkmm/2.36.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 141693` at 8960ed15 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- ams-lv2
- artyFX
- collectd
- collectd-data
- easyeffects
- gtkd
- k3d
- photoflow
- pulseeffects-legacy
- spring
- springLobby
- tilix

  2 packages failed to build:

- ilixi <https://gist.github.com/4357aae7a88d8dc42cf72475990b5872>
- synfigstudio <https://gist.github.com/553e9fd9e01e3cfc7136d05a0ca7070a>

  281 packages skipped due to time constraints:

- adapta-gtk-theme
- ahoviewer
- arc-theme
- ardour
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- audiality2
- bibata-cursors
- ...

  55 packages built successfully:

- adriconf
- aj-snapshot
- atkmm (gnome2.atkmm)
- atkmm_2_36
- bamf
- cairomm
- clipster
- dockbarx
- evince (gnome.evince)
- faust2jack
- faust2jaqt
- faustPhysicalModeling
- faustStk
- ffado (libffado)
- gexiv2 (gnome.gexiv2)
- glibmm (gnome2.glibmm)
- glibmm_2_68
- gnome-connections
- grilo (gnome.grilo)
- grilo-plugins (gnome.grilo-plugins)
- gtkmm3 (gnome.gtkmm)
- gtksourceviewmm (gnome.gtksourceviewmm)
- gucharmap (gnome.gucharmap)
- libgda (gnome.libgda)
- orca (gnome.orca)
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- yelp-tools (gnome.yelp-tools)
- pangomm (gnome2.pangomm)
- goocanvasmm2
- gst_all_1.gstreamermm
- gthumb
- gtk-frdp
- gtksourceviewmm4
- jack2
- libgdamm
- libsigcxx
- libwnck
- libxmlxx
- libxmlxx3
- pantheon.elementary-dock
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.wingpanel
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pdfchain
- shutter

  7 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libsigcxx/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/goocanvasmm/default.nix:29:5:
```
   |
29 |     license = licenses.lgpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/misc/yelp-tools/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/goocanvasmm/default.nix:30:5:
```
   |
30 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gtksourceviewmm/4.x.nix:27:5:
```
   |
27 |     license = licenses.lgpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/atkmm/2.36.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/orca/default.nix:47:5:
```
   |
47 |     (substituteAll {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
