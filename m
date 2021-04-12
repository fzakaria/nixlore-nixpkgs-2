From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignite: init at 0.9.0
Date: Mon, 12 Apr 2021 21:45:53 +0000
Message-ID: <119261.c818263963@nixpkgs.nixlore.dev>
In-Reply-To: <119261@nixpkgs.nixlore.dev>
References: <119261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119261#issuecomment-818263963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119261` at 97bc539e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- libsForQt5.openbr
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.openbr
- libsForQt514.kdenlive
- ...

  279 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- balsa
- banking
- bookworm
- bubblemail
- ...

  32 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- faust2jack
- frei0r
- gmrender-resurrect
- gnome-network-displays
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- ignite
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.mlt (libsForQt515.mlt ,plasma5Packages.mlt)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt514.phonon-backend-gstreamer
- mailnag
- opencv (opencv4)
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- qt-video-wlr
- qutebrowser
- sound-juicer

  5 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:247:5:
```
    |
247 |     meta = {
    |     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/applications/virtualization/ignite/default.nix:1:3:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:247:5:
```
    |
247 |     meta = {
    |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/virtualization/ignite/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:
  |        ^
```
- warning: unused-argument

Unused argument: `go`.
Near pkgs/applications/virtualization/ignite/default.nix:1:46:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:
  |                                              ^
```
--------

Result of `nixpkgs-review pr 119261` at 64eb4840 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ignite

  2 suggestions:

- warning: unused-argument

Unused argument: `go`.
Near pkgs/applications/virtualization/ignite/default.nix:1:46:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:
  |                                              ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/virtualization/ignite/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:
  |        ^
```
