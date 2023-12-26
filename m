From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelImg: 1.8.3 -> 1.8.6
Date: Tue, 26 Dec 2023 15:32:18 +0000
Message-ID: <228562.c1869618450@nixpkgs.nixlore.dev>
In-Reply-To: <228562@nixpkgs.nixlore.dev>
References: <228562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228562#issuecomment-1869618450
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

labelImg crashes when I click open folder
```
$ nix shell github:TheDelus/nixpkgs/bump-and-fix-labelImg#labelImg

$ labelImg

Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
/nix/store/w08svjsqrj7zncvzkd7fwa82nazwmsk1-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/w08svjsqrj7zncvzkd7fwa82nazwmsk1-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/zx48rsavh81fz3winyz2cgbqmnmvdz6f-gvfs-1.52.1/lib/gio/modules/libgvfsdbus.so)
Failed to load module: /nix/store/zx48rsavh81fz3winyz2cgbqmnmvdz6f-gvfs-1.52.1/lib/gio/modules/libgvfsdbus.so
QApplication: invalid style override 'Nordic-Polar' passed, ignoring it.
	Available styles: Windows, Fusion

(python3.10:20624): Gtk-WARNING **: 23:30:57.207: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/sqxcdwx3vnyn0qyw777mzjl786q5a0ls-ibus-1.5.28/lib/libibus-1.0.so.5)

(python3.10:20624): Gtk-WARNING **: 23:30:57.207: Loading IM context type 'ibus' failed

(python3.10:20624): Gtk-WARNING **: 23:30:57.208: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/sqxcdwx3vnyn0qyw777mzjl786q5a0ls-ibus-1.5.28/lib/libibus-1.0.so.5)

(python3.10:20624): Gtk-WARNING **: 23:30:57.208: Loading IM context type 'ibus' failed

(python3.10:20624): Gtk-WARNING **: 23:30:57.208: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/sqxcdwx3vnyn0qyw777mzjl786q5a0ls-ibus-1.5.28/lib/libibus-1.0.so.5)

(python3.10:20624): Gtk-WARNING **: 23:30:57.208: Loading IM context type 'ibus' failed

(python3.10:20624): Gtk-WARNING **: 23:30:57.209: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/sqxcdwx3vnyn0qyw777mzjl786q5a0ls-ibus-1.5.28/lib/libibus-1.0.so.5)

(python3.10:20624): Gtk-WARNING **: 23:30:57.209: Loading IM context type 'ibus' failed

(python3.10:20624): Gtk-WARNING **: 23:30:57.210: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/sqxcdwx3vnyn0qyw777mzjl786q5a0ls-ibus-1.5.28/lib/libibus-1.0.so.5)

(python3.10:20624): Gtk-WARNING **: 23:30:57.210: Loading IM context type 'ibus' failed
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
/nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/zx48rsavh81fz3winyz2cgbqmnmvdz6f-gvfs-1.52.1/lib/gio/modules/libgvfsdbus.so)
Failed to load module: /nix/store/zx48rsavh81fz3winyz2cgbqmnmvdz6f-gvfs-1.52.1/lib/gio/modules/libgvfsdbus.so

(python3.10:20624): Gtk-WARNING **: 23:30:59.061: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /home/cryolitia/.nix-profile/share/icons/Adwaita/scalable/status/image-missing.svg: Unable to load image-loading module: /nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libm.so.6: version `GLIBC_2.38' not found (required by /nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /home/cryolitia/.nix-profile/share/icons/Adwaita/scalable/status/image-missing.svg: Unable to load image-loading module: /nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libm.so.6: version `GLIBC_2.38' not found (required by /nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
zsh: abort (core dumped)  labelImg

```
seems like https://github.com/NixOS/nixpkgs/issues/271549
