From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Tue, 15 Mar 2022 18:22:02 +0000
Message-ID: <164157.c1068314783@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1068314783
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the [source code](https://gitlab.gnome.org/search?search=ENABLE_DBUS&group_id=8&project_id=1542&scope=&search_code=true&snippets=false&repository_ref=main&nav_source=navbar), I really would not worry about that.

https://github.com/freedesktop/dbus/blob/master/dbus/dbus-sysdeps-unix.c#L235

> Could you share the error message?

error message
```
Building documentation for evince
ERROR: Error in gtkdoc helper script:

ERROR: ['/nix/store/zk5ii68fi827jpzmv8blyq453avd62b7-gtk-doc-1.33.2/bin/gtkdoc-scangobj', '--types=/tmp/nix-build-evince-41.3.drv-11/evince-41.3/help/reference/shell/evince.types', '--module=evince', '--run=', '--cflags=-I/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/shell/. -I/tmp/nix-build-evince-41.3.drv-11/evince-41.3/shell/. -I/nix/store/v8wb9725qxsa7s02jannx1ph3z8hilv4-glib-2.70.2-dev/include -I/nix/store/v8wb9725qxsa7s02jannx1ph3z8hilv4-glib-2.70.2-dev/include/glib-2.0 -I/nix/store/zb5afji7wmlz94mlg6nrms7w7k434v2a-glib-2.70.2/lib/glib-2.0/include -I/nix/store/gvhdrv37pgnpca65xcqcj07hwjbfzbxv-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/jv2nycz88jacvmkfxbi37gwzln90qmvk-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/c09k9il7zsx0zlznhpr0k00ndjh9x847-gtk+3-3.24.31-dev/include/gtk-3.0 -I/nix/store/l7wvvmx1p4a3iii32hzgyivjl411pk12-cairo-1.16.0-dev/include/cairo -I/nix/store/lscrawhm7m93iz6vvk4hy0vpyhz60y7p-freetype-2.11.1-dev/include/freetype2 -I/nix/store/lscrawhm7m93iz6vvk4hy0vpyhz60y7p-freetype-2.11.1-dev/include -I/nix/store/s73qi9sn3rp17w7g3xdmm7034vsz9vrk-pango-1.50.3-dev/include/pango-1.0 -I/nix/store/dca5gf0visbmkaw7rv5c23b90448vl4s-harfbuzz-3.2.0-dev/include/harfbuzz -I/nix/store/98v6ygp2n36x6cy65h1nvk2qkkzdrrba-libhandy-1.5.0-dev/include/libhandy-1 -I/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/. -I/tmp/nix-build-evince-41.3.drv-11/evince-41.3/. -DHAVE_CONFIG_H', '--ldflags=-L/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/shell -Wl,-rpath,/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/shell -L/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libview -Wl,-rpath,/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libview -L/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libdocument -Wl,-rpath,/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libdocument -lshell41 -L/nix/store/zb5afji7wmlz94mlg6nrms7w7k434v2a-glib-2.70.2/lib -L/nix/store/64wydr268pw9sqrn3rhpf4i60sm9gh9f-gdk-pixbuf-2.42.6/lib -lgdk_pixbuf-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/4928qs3b0488p5zy4g5888cbdab3fj5f-atk-2.36.0/lib -L/nix/store/glakpn4m7dya032x598qcyqc7bc09bl3-gtk+3-3.24.31/lib -L/nix/store/gc38hfn84k2c08sgrxs7b6rab79m6b4c-cairo-1.16.0/lib -L/nix/store/hs92r4hgkpgpnjfx5kchmj0yjsnrszr9-pango-1.50.3/lib -L/nix/store/d24zmhpxqki4b98d5psfdqzr600kyq50-harfbuzz-3.2.0/lib -L/nix/store/6f1qmbraiw9whc77iikaksc2qz70fn3b-libhandy-1.5.0/lib -lhandy-1 -lgtk-3 -lgdk-3 -lz -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgio-2.0 -lm', '--cc=gcc', '--ld=gcc', '--output-dir=/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/help/reference/shell'] failed with status 1
/nix/store/2aax9pab1p01050bkw0i63j43ccr8smw-binutils-2.35.2/bin/ld: evince-scan.o: in function `main':
evince-scan.c:(.text.startup+0x50): undefined reference to `ev_media_player_keys_get_type'
collect2: error: ld returned 1 exit status
2022-03-15 18:21:02,483:scangobj.py:execute_command:1289:WARNING:Linking scanner failed: 1, command: gcc evince-scan.o -L/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/shell -Wl,-rpath,/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/shell -L/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libview -Wl,-rpath,/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libview -L/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libdocument -Wl,-rpath,/tmp/nix-build-evince-41.3.drv-11/evince-41.3/build/libdocument -lshell41 -L/nix/store/zb5afji7wmlz94mlg6nrms7w7k434v2a-glib-2.70.2/lib -L/nix/store/64wydr268pw9sqrn3rhpf4i60sm9gh9f-gdk-pixbuf-2.42.6/lib -lgdk_pixbuf-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/4928qs3b0488p5zy4g5888cbdab3fj5f-atk-2.36.0/lib -L/nix/store/glakpn4m7dya032x598qcyqc7bc09bl3-gtk+3-3.24.31/lib -L/nix/store/gc38hfn84k2c08sgrxs7b6rab79m6b4c-cairo-1.16.0/lib -L/nix/store/hs92r4hgkpgpnjfx5kchmj0yjsnrszr9-pango-1.50.3/lib -L/nix/store/d24zmhpxqki4b98d5psfdqzr600kyq50-harfbuzz-3.2.0/lib -L/nix/store/6f1qmbraiw9whc77iikaksc2qz70fn3b-libhandy-1.5.0/lib -lhandy-1 -lgtk-3 -lgdk-3 -lz -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgio-2.0 -lm -o evince-scan
```
