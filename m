From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.18.2 -> 1.18.4
Date: Wed, 28 Apr 2021 23:58:46 +0000
Message-ID: <121097.c828854349@nixpkgs.nixlore.dev>
In-Reply-To: <121097@nixpkgs.nixlore.dev>
References: <121097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121097#issuecomment-828854349
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121097` at 52851b3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  189 packages marked as broken and skipped:

- aqemu
- couchdb
- curaByDagoma
- cura_stable
- cuter
- displaycal
- dockbarx
- erlangR18
- erlangR19
- flamerobin
- ...

  1 package failed to build:

- libnice <https://gist.github.com/cb4f38d20a446ce6062f3f03ca59c9ad>

  1088 packages skipped due to time constraints:

- MIDIVisualizer
- Sylk
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aegisub
- ahoviewer
- alarm-clock-applet
- almanah
- alpine-make-vm-image
- amarok (amarok-kf5)
- ...

  14 packages built successfully:

- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gsound (gnome3.gsound)
- gst_all_1.gst-devtools
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-good
- gst_all_1.gst-plugins-ugly
- gst_all_1.gstreamer
- kodelife
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- nice-dcv-client
- python38Packages.gst-python
- python39Packages.gst-python

  9 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gstreamer/base/default.nix:54:5:
```
   |
54 |     ./fix_pkgconfig_includedir.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gstreamer/ges/default.nix:33:5:
```
   |
33 |     ./fix_pkgconfig_includedir.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gstreamer/ges/default.nix:69:3:
```
   |
69 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gstreamer/libav/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gst-python/default.nix:55:3:
```
   |
55 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gstreamer/devtools/default.nix:56:3:
```
   |
56 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gstreamer/devtools/default.nix:23:5:
```
   |
23 |     ./fix_pkgconfig_includedir.patch
   |     ^
```
- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/development/libraries/gstreamer/core/default.nix:15:3:
```
   |
15 | , darwin
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gstreamer/core/default.nix:41:5:
```
   |
41 |     ./fix_pkgconfig_includedir.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
