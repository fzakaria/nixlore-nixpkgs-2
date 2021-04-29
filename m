From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdread: 6.1.1 -> 6.1.2
Date: Thu, 29 Apr 2021 20:53:52 +0000
Message-ID: <121198.c829588999@nixpkgs.nixlore.dev>
In-Reply-To: <121198@nixpkgs.nixlore.dev>
References: <121198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121198#issuecomment-829588999
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121198` at 5fb84c93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  8 packages built successfully:

- gst_all_1.gst-plugins-ugly
- libdvdnav
- libdvdread
- lsdvd
- lxdvdrip
- ogmtools
- transcode
- vobcopy

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libdvdread/default.nix:23:5:
```
   |
23 |     license = lib.licenses.gpl2;
   |     ^
```
