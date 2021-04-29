From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.2 -> 1.4.3
Date: Thu, 29 Apr 2021 19:27:07 +0000
Message-ID: <121178.c829526637@nixpkgs.nixlore.dev>
In-Reply-To: <121178@nixpkgs.nixlore.dev>
References: <121178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121178#issuecomment-829526637
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121178` at e2e454d5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- hydrus
- libsForQt512.dragon
- libsForQt512.elisa
- libsForQt512.k3b
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.phonon-backend-gstreamer
- ...

  439 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- alarm-clock-applet
- almanah
- anki
- anki-bin
- ankisyncd
- apostrophe
- appimage-run
- apple-music-electron
- ...

  11 packages built successfully:

- gst_all_1.gst-plugins-ugly
- libdvdcss
- libdvdnav
- libdvdnav_4_2_1
- libdvdread
- libdvdread_4_9_9
- lsdvd
- lxdvdrip
- ogmtools
- transcode
- vobcopy

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libdvdcss/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libdvdcss/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
