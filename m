From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Thu, 18 Feb 2021 12:00:04 +0000
Message-ID: <113263.c781294020@nixpkgs.nixlore.dev>
In-Reply-To: <113263@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#issuecomment-781294020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113263` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.elisa
- libsForQt512.kdenlive
- libsForQt514.elisa
- libsForQt514.kdenlive
- pbis-open
- python37Packages.rl-coach
- python38Packages.rl-coach
- python39Packages.rl-coach
- xmonad_log_applet

  11 packages failed to build and already failed to build on hydra master:

- citrix_workspace: log was empty
- (citrix_workspace_21_01_0): log was empty
- citrix_workspace_20_04_0: log was empty
- citrix_workspace_20_06_0: log was empty
- citrix_workspace_20_09_0: log was empty
- citrix_workspace_20_10_0: log was empty
- citrix_workspace_20_12_0: log was empty
- soundkonverter: log was empty
- (libsForQt5.soundkonverter): log was empty
- libsForQt512.soundkonverter: log was empty
- libsForQt514.soundkonverter: log was empty

  1 package failed to build and are new build failure:

- obs-ndi: log was empty

168 packages built:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- autofs5
- bubblemail
- calls
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- dropbox
- dropbox-cli
- elementary-planner
- empathy (gnome3.empathy)
- enum4linux
- enum4linux-ng
- evolution
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- far2l
- fdm
- feedreader
- ffmpeg-full
- firefox-beta-bin-unwrapped
- firefox-bin-unwrapped
- firefox-devedition-bin-unwrapped
- folks (gnome3.folks)
- gfbgraph (gnome3.gfbgraph)
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gnome-photos (gnome3.gnome-photos)
- gnome-recipes
- gvfs (gnome2.gvfs)
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.cheese
- gnome3.file-roller
- gnome3.geary
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-flashback
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-online-miners
- gnome3.gnome-panel
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- grilo-plugins (gnome3.grilo-plugins)
- gnome3.gvfs
- libgdata (gnome3.libgdata)
- libzapojit (gnome3.libzapojit)
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- rhythmbox (gnome3.rhythmbox)
- shotwell (gnome3.shotwell)
- gnome3.totem
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- handbrake
- heimdal (libheimdal)
- kodi
- kodi-gbm
- kodi-wayland
- kodiGBM
- kodiPlain (kodiPlugins.kodi)
- kodiPlainWayland
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.kodi-platform
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- ldb
- libchop
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt5.kio-extras (libsForQt515.kio-extras ,plasma5Packages.kio-extras)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.kdenetwork-filesharing
- libsForQt512.kio-extras
- libsForQt512.phonon-backend-vlc
- libsForQt514.kdenetwork-filesharing
- libsForQt514.kio-extras
- libsForQt514.phonon-backend-vlc
- libvlc
- liquidsoap
- lutris
- lutris-free
- mailnagWithPlugins
- manim
- mate.caja-dropbox
- megaglest
- minitube
- mpd
- obs-gstreamer
- obs-move-transition
- obs-studio
- obs-v4l2sink
- obs-wlrobs
- olive-editor
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- php73Extensions.smbclient
- phpExtensions.smbclient (php74Extensions.smbclient)
- php80Extensions.smbclient
- pipelight
- playonlinux
- printrun
- pulseaudio-hsphfpd
- pympress
- python37Packages.gym
- python37Packages.moderngl-window
- python37Packages.pydub
- python37Packages.pyglet
- python37Packages.pysmbc
- python37Packages.python-vlc
- python37Packages.pytmx
- python37Packages.roboschool
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pysmbc
- python38Packages.python-vlc
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pysmbc
- python39Packages.python-vlc
- python39Packages.pytmx
- python39Packages.roboschool
- qemu_full
- rabbitvcs
- reaper
- samba (samba4)
- smbnetfs
- sssd
- strawberry
- system-config-printer
- tdb
- tribler
- vlc (vlc_qt5)
- webcamoid

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

adapta-gtk-theme:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/data/themes/adapta/default.nix:45:5:
```
   |
45 |     license = with licenses; [ gpl2 cc-by-sa-30 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

autofs5:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/autofs/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
rpcsvc-proto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/autofs/default.nix:39:3:
```
   |
39 |   buildInputs = [ linuxHeaders libtirpc libxml2 kerberos kmod openldap sssd
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/autofs/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

bubblemail:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

calls:

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/networking/calls/default.nix:39:3:
```
   |
39 |   nativeBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md
Unused argument: `xorg`.
Near pkgs/applications/networking/calls/default.nix:22:3:
```
   |
22 | , xorg
   |   ^
```
Unused argument: `libxml2`.
Near pkgs/applications/networking/calls/default.nix:24:3:
```
   |
24 | , libxml2
   |   ^
```
chrome-gnome-shell:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix:67:5:
```
   |
67 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

cinnamon.cinnamon-common:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-common/default.nix:166:5:
```
    |
166 |     license = [ licenses.gpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/cinnamon/cinnamon-common/default.nix:73:3:
```
   |
73 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

cinnamon.cinnamon-control-center:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:116:5:
```
    |
116 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Unused argument: `gnome-menus`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:11:3:
```
   |
11 | , gnome-menus
   |   ^
```
Unused argument: `systemd`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:13:3:
```
   |
13 | , systemd
   |   ^
```
Unused argument: `upower`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:14:3:
```
   |
14 | , upower
   |   ^
```
Unused argument: `ibus`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:19:3:
```
   |
19 | , ibus
   |   ^
```
Unused argument: `libpulseaudio`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:20:3:
```
   |
20 | , libpulseaudio
   |   ^
```
Unused argument: `isocodes`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:21:3:
```
   |
21 | , isocodes
   |   ^
```
Unused argument: `kerberos`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:22:3:
```
   |
22 | , kerberos
   |   ^
```
Unused argument: `gnome3`.
Near pkgs/desktops/cinnamon/cinnamon-control-center/default.nix:30:3:
```
   |
30 | , gnome3
   |   ^
```
cinnamon.cinnamon-gsettings-overrides:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
cinnamon.cinnamon-screensaver:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:112:5:
```
    |
112 |     license = [ licenses.gpl2 licenses.lgpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:112:5:
```
    |
112 |     license = [ licenses.gpl2 licenses.lgpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:67:3:
```
   |
67 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:49:5:
```
   |
49 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `libnotify`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:14:3:
```
   |
14 | , libnotify
   |   ^
```
Unused argument: `libxkbfile`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:15:3:
```
   |
15 | , libxkbfile
   |   ^
```
Unused argument: `cinnamon-menus`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:16:3:
```
   |
16 | , cinnamon-menus
   |   ^
```
Unused argument: `libxklavier`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:18:3:
```
   |
18 | , libxklavier
   |   ^
```
Unused argument: `networkmanager`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:19:3:
```
   |
19 | , networkmanager
   |   ^
```
Unused argument: `libwacom`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:20:3:
```
   |
20 | , libwacom
   |   ^
```
Unused argument: `tzdata`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:24:3:
```
   |
24 | , tzdata
   |   ^
```
Unused argument: `glibc`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:25:3:
```
   |
25 | , glibc
   |   ^
```
citrix_workspace_20_04_0:

A likely typo in `dontAutoPatchelf` argument was found, did you mean `dontPatchELF`?

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:195:3:
```
    |
195 |   dontAutoPatchelf = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:64:3:
```
   |
64 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

citrix_workspace_20_06_0:

A likely typo in `dontAutoPatchelf` argument was found, did you mean `dontPatchELF`?

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:195:3:
```
    |
195 |   dontAutoPatchelf = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:64:3:
```
   |
64 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

citrix_workspace_20_09_0:

A likely typo in `dontAutoPatchelf` argument was found, did you mean `dontPatchELF`?

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:195:3:
```
    |
195 |   dontAutoPatchelf = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:64:3:
```
   |
64 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

citrix_workspace_20_10_0:

A likely typo in `dontAutoPatchelf` argument was found, did you mean `dontPatchELF`?

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:195:3:
```
    |
195 |   dontAutoPatchelf = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:64:3:
```
   |
64 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

citrix_workspace_20_12_0:

A likely typo in `dontAutoPatchelf` argument was found, did you mean `dontPatchELF`?

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:195:3:
```
    |
195 |   dontAutoPatchelf = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:64:3:
```
   |
64 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

citrix_workspace:

A likely typo in `dontAutoPatchelf` argument was found, did you mean `dontPatchELF`?

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:195:3:
```
    |
195 |   dontAutoPatchelf = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
gcc-unwrapped is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/remote/citrix-workspace/generic.nix:64:3:
```
   |
64 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

clementine:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/clementine/default.nix:71:5:
```
   |
71 |     buildInputs = buildInputs ++ [ makeWrapper ] ++ gst_plugins;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchpatch`.
Near pkgs/applications/audio/clementine/default.nix:1:39:
```
  |
1 | { lib, mkDerivation, fetchFromGitHub, fetchpatch, boost, cmake, chromaprint, gettext, gst_all_1, liblastfm
  |                                       ^
```
clementineUnfree:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/clementine/default.nix:105:5:
```
    |
105 |     buildInputs = buildInputs ++ [ libspotify makeWrapper ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchpatch`.
Near pkgs/applications/audio/clementine/default.nix:1:39:
```
  |
1 | { lib, mkDerivation, fetchFromGitHub, fetchpatch, boost, cmake, chromaprint, gettext, gst_all_1, liblastfm
  |                                       ^
```
dropbox-cli:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/dropbox/cli.nix:63:3:
```
   |
63 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/dropbox/cli.nix:31:5:
```
   |
31 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

elementary-planner:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/elementary-planner/default.nix:72:5:
```
   |
72 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

empathy:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/core/empathy/default.nix:144:5:
```
    |
144 |     license = [ licenses.gpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

enum4linux:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/security/enum4linux/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/enum4linux/default.nix:13:3:
```
   |
13 |   buildInputs = [ samba perl openldap ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/enum4linux/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

evolution-data-server:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/core/evolution-data-server/default.nix:60:5:
```
   |
60 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/evolution-data-server/default.nix:19:5:
```
   |
19 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

evolution:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/evolution/evolution/default.nix:117:5:
```
    |
117 |     ./moduledir_from_env.patch
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

evolutionWithPlugins:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
far2l:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/far2l/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchpatch`.
Near pkgs/applications/misc/far2l/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash
  |                                 ^
```
fdm:

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/fdm/default.nix:15:3:
```
   |
15 |   buildInputs = [ openssl tdb zlib flex bison ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/fdm/default.nix:15:3:
```
   |
15 |   buildInputs = [ openssl tdb zlib flex bison ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/fdm/default.nix:15:3:
```
   |
15 |   buildInputs = [ openssl tdb zlib flex bison ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

feedreader:

Unused argument: `pantheon`.
Near pkgs/applications/networking/feedreaders/feedreader/default.nix:3:73:
```
  |
3 | , gtk3, libgee, libpeas, librest, webkitgtk, gsettings-desktop-schemas, pantheon
  |                                                                         ^
```
firefox-beta-bin-unwrapped:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:147:3:
```
    |
147 |   patchPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:140:3:
```
    |
140 |   buildInputs = [ wrapGAppsHook gtk3 gnome3.adwaita-icon-theme ];
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:152:3:
```
    |
152 |   installPhase =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

firefox-bin-unwrapped:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:147:3:
```
    |
147 |   patchPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:140:3:
```
    |
140 |   buildInputs = [ wrapGAppsHook gtk3 gnome3.adwaita-icon-theme ];
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:152:3:
```
    |
152 |   installPhase =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

firefox-devedition-bin-unwrapped:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:147:3:
```
    |
147 |   patchPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:140:3:
```
    |
140 |   buildInputs = [ wrapGAppsHook gtk3 gnome3.adwaita-icon-theme ];
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:152:3:
```
    |
152 |   installPhase =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

gfbgraph:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gfbgraph/default.nix:47:5:
```
   |
47 |     license = licenses.lgpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gnome3.bijiben:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/apps/gnome-notes/default.nix:82:5:
```
   |
82 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gnome3.cheese:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/apps/cheese/default.nix:114:5:
```
    |
114 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/desktops/gnome-3/apps/cheese/default.nix:108:3:
```
    |
108 |   enableParallelBuilding = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

gnome3.geary:

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/desktops/gnome-3/misc/geary/default.nix:126:3:
```
    |
126 |   checkPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchpatch`.
Near pkgs/desktops/gnome-3/misc/geary/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
gnome3.gnome-applets:

Unused argument: `tracker`.
Near pkgs/desktops/gnome-3/misc/gnome-applets/default.nix:19:3:
```
   |
19 | , tracker
   |   ^
```
gnome3.gnome-boxes:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix:141:5:
```
    |
141 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gnome3.gnome-calendar:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix:90:5:
```
   |
90 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gnome3.gnome-contacts:

Unused argument: `fetchpatch`.
Near pkgs/desktops/gnome-3/core/gnome-contacts/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
gnome3.gnome-control-center:

Unused argument: `gnome-session`.
Near pkgs/desktops/gnome-3/core/gnome-control-center/default.nix:25:3:
```
   |
25 | , gnome-session
   |   ^
```
gnome3.gnome-flashback:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix:194:7:
```
    |
194 |       license = licenses.gpl2;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gnome3.gnome-initial-setup:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-initial-setup/default.nix:83:5:
```
   |
83 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `yelp`.
Near pkgs/desktops/gnome-3/core/gnome-initial-setup/default.nix:33:3:
```
   |
33 | , yelp
   |   ^
```
gnome3.gnome-maps:

gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/apps/gnome-maps/default.nix:50:3:
```
   |
50 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gnome3.gnome-session:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-session/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

gnome3.gnome-shell:

gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/core/gnome-shell/default.nix:120:3:
```
    |
120 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gnome3.gnome-software:

appstream-glib is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/core/gnome-software/default.nix:75:3:
```
   |
75 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-software/default.nix:53:5:
```
   |
53 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

gnome3.gnome-user-share:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/core/gnome-user-share/default.nix:93:5:
```
   |
93 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

gnomeExtensions.easyScreenCast:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/extensions/EasyScreenCast/default.nix:16:5:
```
   |
16 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

gnomeExtensions.night-theme-switcher:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix:14:3:
```
   |
14 |   buildInputs = [ glib gnome3.gnome-shell unzip ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gnome-photos:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/graphics/gnome-photos/default.nix:49:5:
```
   |
49 |     ./installed-tests-path.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

gnome-recipes:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/gnome-recipes/default.nix:76:5:
```
   |
76 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

grilo-plugins:

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/grilo-plugins/default.nix:98:5:
```
   |
98 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

handbrake:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/handbrake/default.nix:145:5:
```
    |
145 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

heimdal:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/kerberos/heimdal.nix:94:3:
```
   |
94 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/kerberos/heimdal.nix:21:15:
```
   |
21 |   patches = [ ./heimdal-make-missing-headers.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiGBM:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

kodiPlain:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/kodi/default.nix:288:7:
```
    |
288 |       license     = licenses.gpl2;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/kodi/default.nix:159:5:
```
    |
159 |     buildInputs = [
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/kodi/default.nix:159:5:
```
    |
159 |     buildInputs = [
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchpatch`.
Near pkgs/applications/video/kodi/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchpatch, fetchurl, fetchFromGitHub, autoconf, automake, libtool, makeWrapper, linuxHeaders
  |                ^
```
Unused argument: `autoreconfHook`.
Near pkgs/applications/video/kodi/default.nix:4:23:
```
  |
4 | , boost, avahi, lame, autoreconfHook
  |                       ^
```
Unused argument: `glew`.
Near pkgs/applications/video/kodi/default.nix:8:27:
```
  |
8 | , alsaLib, libGLU, libGL, glew, fontconfig, freetype, ftgl
  |                           ^
```
kodiPlainWayland:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

kodiPlugins.inputstream-adaptive:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.joystick:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.kodi-platform:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/kodi/plugins.nix:51:5:
```
   |
51 |     buildInputs = [ kodiPlain libcec_platform tinyxml ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/video/kodi/plugins.nix:51:5:
```
   |
51 |     buildInputs = [ kodiPlain libcec_platform tinyxml ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.pvr-hdhomerun:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.pvr-hts:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.pvr-iptvsimple:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.steam-controller:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.vfs-libarchive:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.vfs-sftp:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

ldb:

A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/development/libraries/ldb/default.nix:49:3:
```
   |
49 |   wafConfigureFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ldb/default.nix:57:3:
```
   |
57 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libchop:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libchop/default.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libchop/default.nix:14:15:
```
   |
14 |   patches = [ ./gets-undeclared.patch ./size_t.patch ./0001-Fix-RPC-compilation-when-using-libtirpc-rather-than-.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libchop/default.nix:14:39:
```
   |
14 |   patches = [ ./gets-undeclared.patch ./size_t.patch ./0001-Fix-RPC-compilation-when-using-libtirpc-rather-than-.patch ];
   |                                       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libchop/default.nix:14:54:
```
   |
14 |   patches = [ ./gets-undeclared.patch ./size_t.patch ./0001-Fix-RPC-compilation-when-using-libtirpc-rather-than-.patch ];
   |                                                      ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

libgdata:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libgdata/default.nix:34:5:
```
   |
34 |     ./installed-tests-path.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

libsForQt512.kdenetwork-filesharing:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdenetwork-filesharing.nix:10:5:
```
   |
10 |     license = [ lib.licenses.gpl2 lib.licenses.lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdenetwork-filesharing.nix:10:5:
```
   |
10 |     license = [ lib.licenses.gpl2 lib.licenses.lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt512.kio-extras:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kio-extras.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kio-extras.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt512.phonon-backend-vlc:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/phonon/backends/vlc.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libsForQt512.soundkonverter:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/soundkonverter/default.nix:77:5:
```
   |
77 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

libsForQt514.kdenetwork-filesharing:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdenetwork-filesharing.nix:10:5:
```
   |
10 |     license = [ lib.licenses.gpl2 lib.licenses.lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdenetwork-filesharing.nix:10:5:
```
   |
10 |     license = [ lib.licenses.gpl2 lib.licenses.lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt514.kio-extras:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kio-extras.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kio-extras.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt514.phonon-backend-vlc:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/phonon/backends/vlc.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libsForQt514.soundkonverter:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/soundkonverter/default.nix:77:5:
```
   |
77 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

libsForQt5.elisa:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/elisa.nix:44:5:
```
   |
44 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Unused argument: `fetchFromGitHub`.
Near pkgs/applications/kde/elisa.nix:2:3:
```
  |
2 | , fetchFromGitHub
  |   ^
```
libsForQt5.kdenetwork-filesharing:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdenetwork-filesharing.nix:10:5:
```
   |
10 |     license = [ lib.licenses.gpl2 lib.licenses.lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdenetwork-filesharing.nix:10:5:
```
   |
10 |     license = [ lib.licenses.gpl2 lib.licenses.lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.kdenlive:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/kde/kdenlive.nix:43:3:
```
   |
43 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

libsForQt5.kio-extras:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kio-extras.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kio-extras.nix:12:5:
```
   |
12 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.phonon-backend-vlc:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/phonon/backends/vlc.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

libvlc:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/vlc/default.nix:95:3:
```
   |
95 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/vlc/default.nix:37:3:
```
   |
37 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

liquidsoap:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/audio/liquidsoap/full.nix:71:5:
```
   |
71 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/audio/liquidsoap/full.nix:53:3:
```
   |
53 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

lutris-free:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
lutris:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
mailnagWithPlugins:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

manim:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/manim/default.nix:16:15:
```
   |
16 |   patches = [ ./remove-dependency-constraints.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `fetchFromGitHub`.
Near pkgs/applications/video/manim/default.nix:1:32:
```
  |
1 | { lib, buildPythonApplication, fetchFromGitHub, pythonOlder, file, fetchpatch
  |                                ^
```
Unused argument: `fetchpatch`.
Near pkgs/applications/video/manim/default.nix:1:68:
```
  |
1 | { lib, buildPythonApplication, fetchFromGitHub, pythonOlder, file, fetchpatch
  |                                                                    ^
```
mate.caja-dropbox:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/caja-dropbox/default.nix:49:5:
```
   |
49 |     license = with licenses; [ gpl3 cc-by-nd-30 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/mate/caja-dropbox/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

megaglest:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/megaglest/default.nix:53:5:
```
   |
53 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/megaglest/default.nix:32:3:
```
   |
32 |   buildInputs = [ git curl SDL2 xercesc openal lua libpng libjpeg libvlc wxGTK
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/megaglest/default.nix:32:3:
```
   |
32 |   buildInputs = [ git curl SDL2 xercesc openal lua libpng libjpeg libvlc wxGTK
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

MIDIVisualizer:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/midi-visualizer/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

minitube:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/minitube/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

mpd:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/mpd/default.nix:176:9:
```
    |
176 |         license     = licenses.gpl2;
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/servers/mpd/default.nix:152:7:
```
    |
152 |       enableParallelBuilding = true;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

obs-move-transition:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/obs-studio/obs-move-transition.nix:33:15:
```
   |
33 |   patches = [ ./rename-obs-move-transition-cmake.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `fetchpatch`.
Near pkgs/applications/video/obs-studio/obs-move-transition.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Unused argument: `fetchurl`.
Near pkgs/applications/video/obs-studio/obs-move-transition.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
obs-ndi:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/obs-studio/obs-ndi.nix:38:5:
```
   |
38 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/obs-studio/obs-ndi.nix:24:15:
```
   |
24 |   patches = [ ./fix-search-path.patch ./hardcode-ndi-path.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/obs-studio/obs-ndi.nix:24:39:
```
   |
24 |   patches = [ ./fix-search-path.patch ./hardcode-ndi-path.patch ];
   |                                       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

obs-studio:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/obs-studio/default.nix:122:5:
```
    |
122 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/default.nix:55:3:
```
   |
55 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/default.nix:55:3:
```
   |
55 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

obs-v4l2sink:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/obs-studio/v4l2sink.nix:52:5:
```
   |
52 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

obs-wlrobs:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/obs-studio/wlrobs.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
meson is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/wlrobs.nix:24:3:
```
   |
24 |   buildInputs = [ libX11 libGL libdrm meson ninja pkg-config wayland obs-studio ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
ninja is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/wlrobs.nix:24:3:
```
   |
24 |   buildInputs = [ libX11 libGL libdrm meson ninja pkg-config wayland obs-studio ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/obs-studio/wlrobs.nix:24:3:
```
   |
24 |   buildInputs = [ libX11 libGL libdrm meson ninja pkg-config wayland obs-studio ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/obs-studio/wlrobs.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

olive-editor:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/olive-editor/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

pantheon.elementary-greeter:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix:89:5:
```
   |
89 |     ./sysconfdir-install.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

pantheon.elementary-session-settings:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix:159:5:
```
    |
159 |     license = licenses.lgpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Unused argument: `substituteAll`.
Near pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix:4:3:
```
  |
4 | , substituteAll
  |   ^
```
Unused argument: `at-spi2-core`.
Near pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix:14:3:
```
   |
14 | , at-spi2-core
   |   ^
```
pantheon.extra-elementary-contracts:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/desktop/extra-elementary-contracts/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/pantheon/desktop/extra-elementary-contracts/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/pantheon/desktop/extra-elementary-contracts/default.nix:20:5:
```
   |
20 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

pantheon.wingpanel-indicator-datetime:

Unused argument: `elementary-calendar`.
Near pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix:18:3:
```
   |
18 | , elementary-calendar
   |   ^
```
pantheon.wingpanel-with-indicators:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix:45:3:
```
   |
45 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/pantheon/desktop/wingpanel/default.nix:61:5:
```
   |
61 |     ./indicators.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

php73Extensions.smbclient:

Package is missing a license

Near pkgs/development/php-packages/smbclient/default.nix:13:3:
```
   |
13 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

php80Extensions.smbclient:

Package is missing a license

Near pkgs/development/php-packages/smbclient/default.nix:13:3:
```
   |
13 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

phpExtensions.smbclient:

Package is missing a license

Near pkgs/development/php-packages/smbclient/default.nix:13:3:
```
   |
13 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

pipelight:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/pipelight/default.nix:24:15:
```
   |
24 |   patches = [ ./pipelight.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

pulseaudio-hsphfpd:

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/pulseaudio/pali.nix:104:3:
```
    |
104 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchurl`.
Near pkgs/servers/pulseaudio/pali.nix:3:3:
```
  |
3 | , fetchurl
  |   ^
```
python37Packages.moderngl-window:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `pytest`.
Near pkgs/development/python-modules/moderngl_window/default.nix:10:3:
```
   |
10 | , pytest
   |   ^
```
python37Packages.pydub:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pydub/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.pyglet:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:78:3:
```
   |
78 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pysmbc:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pysmbc/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.python-vlc:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-vlc/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.pytmx:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pytmx/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.roboschool:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.moderngl-window:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `pytest`.
Near pkgs/development/python-modules/moderngl_window/default.nix:10:3:
```
   |
10 | , pytest
   |   ^
```
python38Packages.pydub:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pydub/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.pyglet:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:78:3:
```
   |
78 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pysmbc:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pysmbc/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.python-vlc:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-vlc/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python38Packages.pytmx:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pytmx/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.roboschool:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.moderngl-window:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `pytest`.
Near pkgs/development/python-modules/moderngl_window/default.nix:10:3:
```
   |
10 | , pytest
   |   ^
```
python39Packages.pydub:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pydub/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.pyglet:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:78:3:
```
   |
78 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pysmbc:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pysmbc/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.python-vlc:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-vlc/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python39Packages.pytmx:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pytmx/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.roboschool:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

qemu_full:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/virtualization/qemu/default.nix:80:3:
```
   |
80 |   enableParallelBuilding = true;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:56:3:
```
   |
56 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/qemu/default.nix:56:3:
```
   |
56 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

rhythmbox:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/rhythmbox/default.nix:63:5:
```
   |
63 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

samba:

A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/servers/samba/4.x.nix:142:3:
```
    |
142 |   wafConfigureFlags = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/samba/4.x.nix:191:5:
```
    |
191 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/samba/4.x.nix:61:5:
```
   |
61 |     ./4.x-no-persistent-install.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/samba/4.x.nix:62:5:
```
   |
62 |     ./patch-source3__libads__kerberos_keytab.c.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/samba/4.x.nix:63:5:
```
   |
63 |     ./4.x-no-persistent-install-dynconfig.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/samba/4.x.nix:64:5:
```
   |
64 |     ./4.x-fix-makeflags-parsing.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

smbnetfs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'attr/xattr.h' doesn't match anything in file 'src/function.c'
```
Please check the offending substituteInPlace for typos or changes in source.

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/smbnetfs/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

soundkonverter:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/soundkonverter/default.nix:77:5:
```
   |
77 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

sssd:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sssd/default.nix:99:5:
```
   |
99 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/sssd/default.nix:63:3:
```
   |
63 |   buildInputs = [ augeas dnsutils c-ares curl cyrus_sasl ding-libs libnl libunistring nss
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

strawberry:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/strawberry/default.nix:94:5:
```
   |
94 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/strawberry/default.nix:47:3:
```
   |
47 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

system-config-printer:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/system-config-printer/default.nix:88:5:
```
   |
88 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/system-config-printer/default.nix:85:3:
```
   |
85 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/system-config-printer/default.nix:42:3:
```
   |
42 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/system-config-printer/default.nix:28:5:
```
   |
28 |     ./detect_serverbindir.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

tdb:

A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/development/libraries/tdb/default.nix:44:3:
```
   |
44 |   wafConfigureFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/tdb/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

tribler:

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/p2p/tribler/default.nix:86:5:
```
   |
86 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/p2p/tribler/default.nix:60:3:
```
   |
60 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `pkgs`.
Near pkgs/applications/networking/p2p/tribler/default.nix:1:21:
```
  |
1 | { stdenv, fetchurl, pkgs, python3Packages, makeWrapper
  |                     ^
```
vlc:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/vlc/default.nix:95:3:
```
   |
95 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/vlc/default.nix:37:3:
```
   |
37 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

webcamoid:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
