From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon: 0.31.0 -> 0.31.2
Date: Thu, 04 Feb 2021 11:49:57 +0000
Message-ID: <111877.c773249831@nixpkgs.nixlore.dev>
In-Reply-To: <111877@nixpkgs.nixlore.dev>
References: <111877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111877#issuecomment-773249831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111877` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

25 packages marked as broken and skipped:

- almanah
- aravis
- fractal
- gnome-podcasts
- gnome-recipes
- gnome3.nautilus-python
- gtk4
- gtkd
- mate.atril
- mate.mate-user-guide
- mopidy-musicbox-webclient
- newsflash
- odpdown
- onboard
- picard
- python37Packages.wxPython_4_1
- python38Packages.wxPython_4_1
- python39Packages.wxPython_4_1
- radiotray-ng
- run-scaled
- setzer
- surf
- termplay
- vuze
- yaxg

  9 packages failed to build and already failed to build on hydra master:

- balsa: log was empty
- webkitgtk: log was empty
- gnvim: log was empty
- libmusicbrainz: log was empty
- luakit: log was empty
- pdfpc: log was empty
- pithos: log was empty
- rednotebook: log was empty
- sayonara: log was empty

  25 packages failed to build and are new build failures:

- (gnome3.webkitgtk): log was empty
- gnvim-unwrapped: log was empty
- gst_all_1.gst-editing-services: log was empty
- gst_all_1.gst-plugins-bad: log was empty
- gst_all_1.gst-rtsp-server: log was empty
- haskellPackages.reflex-dom: log was empty
- haskellPackages.webkit2gtk3-javascriptcore: log was empty
- (libmusicbrainz3): log was empty
- libmusicbrainz5: log was empty
- mopidy-iris: log was empty
- mopidy-local: log was empty
- mopidy-mopify: log was empty
- mopidy-mpd: log was empty
- mopidy-mpris: log was empty
- mopidy-scrobbler: log was empty
- mopidy-somafm: log was empty
- mopidy-soundcloud: log was empty
- mopidy-spotify-tunigo: log was empty
- mopidy-tunein: log was empty
- mopidy-youtube: log was empty
- neon: log was empty
- python37Packages.pysvn: log was empty
- python38Packages.pysvn: log was empty
- python39Packages.pysvn: log was empty
- qutebrowser: log was empty
```
builder for '/nix/store/446m0w4dj9gwnaxpw3va3bkm55vy451m-libcanberra-0.30.drv' failed with exit code 2; last 10 log lines:
CC       libcanberra_gtk3_module_la-canberra-gtk-module.lo
canberra-gtk-module.c:28:10: fatal error: 'gdk/gdkx.h' file not found
#include <gdk/gdkx.h>
^~~~~~~~~~~~
1 error generated
.
make[2]: *** [Makefile:1326: libcanberra_gtk3_module_la-canberra-gtk-module.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libcanberra-0.30.drv-0/libcanberra-0.30/src'
make[1]: *** [Makefile:546: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libcanberra-0.30.drv-0/libcanberra-0.30'
make: *** [Makefile:408: all] Error 2
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nixbuilder for '/nix/store/fd3h25c6yg5sg5wbi7sz045lqaxx8910-libspotify-12.1.51-Darwin-universal.zip.drv' failed with exit code 1; last 7 log lines:
trying https://developer.spotify.com/download/libspotify/libspotify-12.1.51-Darwin-universal.zip
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download libspotify-12.1.51-Darwin-universal.zip from any mirror
error: --- InvalidPath -----------------------------------------------------------------------------------------------------------------------------------------------------------------
nixpath '/nix/store/qyq452k41n0diyyr117zvrd34wqyhv6b-libspotify-12.1.51-Darwin-universal.zip' is not valid 
```
I stopped the linux build because it wanted to build libreoffice.
