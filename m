From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sat, 25 Feb 2023 14:03:25 +0000
Message-ID: <218143.c1445126808@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1445126808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something might be wrong with webkitgtk:
```
FAILED: gnome-initial-setup/gnome-initial-setup.p/gis-driver.c.o 
gcc -Ignome-initial-setup/gnome-initial-setup.p -Ignome-initial-setup -I../gnome-initial-setup -I. -I.. -Ignome-initial-setup/pages/account -Ignome-initial-setup/pages/language -Ignome-initial-setup/pages/keyboard -Ignome-initial-setup/pages/network -Ignome-initial-setup/pages/timezone -Ignome-initial-setup/pages/privacy -Ignome-initial-setup/pages/goa -Ignome-initial-setup/pages/password -Ignome-initial-setup/pages/software -Ignome-initial-setup/pages/summary -Ignome-initial-setup/pages/welcome -I/nix/store/dp32rsnj68s56cv2y5v2f2ks2wvbcnah-glib-2.75.3-dev/include -I/nix/store/dp32rsnj68s56cv2y5v2f2ks2wvbcnah-glib-2.75.3-dev/include/glib-2.0 -I/nix/store/v25pz7x5d35jcvyaqij04qw8ccl7sx63-glib-2.75.3/lib/glib-2.0/include -I/nix/store/krqwz3yj9n4llgxazn2c5zjf8pasnyxc-networkmanager-1.40.12-dev/include/libnm -I/nix/store/c19ikswn3kjxy2jsvqb7xc7pd3550sy9-libnma-1.10.6-dev/include/libnma -I/nix/store/h4nnhhqakdbyj53xlyg9j8fgsfiwlfsb-polkit-122-dev/include/polkit-1 -I/nix/store/pzqgn4qm0plmj8dxf7j0d4wg05azzikl-accountsservice-22.08.8-dev/include/accountsservice-1.0 -I/nix/store/c8vi7jpvrlnl8532j96ddpm9x9gq1zbv-geocode-glib-3.26.4-dev/include/geocode-glib-2.0 -I/nix/store/dsj7vaz08ccmk0dhsvb4pl1nvv6lf4mz-gsettings-desktop-schemas-44.beta/include/gsettings-desktop-schemas -I/nix/store/xlyr4h7mbhiang6fzrvy9v7kbbihwixa-gnome-desktop-44.beta-dev/include/gnome-desktop-4.0 -I/nix/store/mrf0afx34d8bbam08mgglaqmvjf9zd3v-fontconfig-2.14.0-dev/include -I/nix/store/ybd7brnb5kavanvz40mg2p5pmgnczi85-freetype-2.12.1-dev/include/freetype2 -I/nix/store/6mzpx0lban46513p6jv9s0vzyaw17c66-gnome-online-accounts-3.46.0-dev/include/goa-1.0 -I/nix/store/0xqmfqxr8i0vqb1yz5dhi36iwc6jwqi0-gnome-online-accounts-3.46.0/lib/goa-1.0/include -I/nix/store/6976l6kykvh2abckizavv66y08p1la3q-gtk4-4.9.4-dev/include/gtk-4.0 -I/nix/store/n8pa2zx0dz9n1rmx6dksmpgx5sp2djz1-cairo-1.16.0-dev/include/cairo -I/nix/store/ybd7brnb5kavanvz40mg2p5pmgnczi85-freetype-2.12.1-dev/include -I/nix/store/z8hilcj0z7j7d9bkakn181ayhq90s29l-gdk-pixbuf-2.42.10-dev/include/gdk-pixbuf-2.0 -I/nix/store/ab83qk4ywjl50m9bqnf3pnv0qa88nxwg-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/691my9sj3wszfcbhdas88yn9s9xjx7wy-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/qw83q8vwmazcqgx3dg030m02fid0iy53-pango-1.50.13-dev/include/pango-1.0 -I/nix/store/zcmk8035dqvhyb3s0i8i4ibd6a43jhsl-harfbuzz-7.0.0-dev/include/harfbuzz -I/nix/store/dp32rsnj68s56cv2y5v2f2ks2wvbcnah-glib-2.75.3-dev/include/gio-unix-2.0 -I/nix/store/91spg9r7fc19p6xgmddldwlk0lg00xvi-gdm-43.0-dev/include -I/nix/store/mxbshfrndzrz2h12p0vbnnrv8a0qgv3w-libgweather-4.2.0-dev/include/libgweather-4.0 -I/nix/store/n8fxc0q8aq7xqxxb613p4sg3ibmx5bsa-geoclue-2.6.0-dev/include/libgeoclue-2.0 -I/nix/store/4xaiyc5fcggxn3jmvndmrvig140xfv21-json-glib-1.6.6-dev/include/json-glib-1.0 -I/nix/store/rq4knsg21h905rsspmdnfq62fzssc230-krb5-1.20.1-dev/include -I/nix/store/094kmma5mcsb9ivmcgxnc9n70plcfyyg-libsecret-0.20.5-dev/include/libsecret-1 -I/nix/store/yz0ln3nkqnnpwxbl92mmd8hn1n3xi68d-libpwquality-1.4.5-dev/include -I/nix/store/lg8dp7y94h9rciw8fla4wm6zg4sigyl6-rest-0.9.1-dev/include/rest-1.0 -I/nix/store/b6js1wiq0pg6d0dcd8mz36l8qv1zp1yw-libsoup-3.3.1-dev/include/libsoup-3.0 -I/nix/store/0z5wasald7dmipjpbx8kw31pj0kzjxpg-libxml2-2.10.3-dev/include/libxml2 -I/nix/store/xzdnzsgv6p1lncf2ab3lr35g0khwbjys-libadwaita-1.3.beta-dev/include/libadwaita-1 -I/nix/store/1703wwh7hcbw1a0cj1kqxmcvcb73jba2-webkitgtk-2.39.90+abi=6.0-dev/include/webkitgtk-6.0 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -mfpmath=sse -msse -msse2 -pthread -mfpmath=sse -msse -msse2 -mfpmath=sse -msse -msse2 -MD -MQ gnome-initial-setup/gnome-initial-setup.p/gis-driver.c.o -MF gnome-initial-setup/gnome-initial-setup.p/gis-driver.c.o.d -o gnome-initial-setup/gnome-initial-setup.p/gis-driver.c.o -c ../gnome-initial-setup/gis-driver.c
In file included from /nix/store/1703wwh7hcbw1a0cj1kqxmcvcb73jba2-webkitgtk-2.39.90+abi=6.0-dev/include/webkitgtk-6.0/webkit/webkit.h:56,
                 from ../gnome-initial-setup/gis-driver.c:31:
/nix/store/1703wwh7hcbw1a0cj1kqxmcvcb73jba2-webkitgtk-2.39.90+abi=6.0-dev/include/webkitgtk-6.0/webkit/WebKitJavascriptResult.h:31:10: fatal error: JavaScriptCore/JSBase.h: No such file or directory
   31 | #include <JavaScriptCore/JSBase.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
Edit(bobby285271): Pushed 56101a176f8e63702cd9e79d48a88d7fe36cbe55, hopefully helps.
