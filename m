From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Thu, 29 Oct 2020 08:33:22 +0000
Message-ID: <101945.c718478229@nixpkgs.nixlore.dev>
In-Reply-To: <101945@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#issuecomment-718478229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101945` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- OSCAR
```
QMAKEPATH=/nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev:/nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev:/nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev:/nix/store/wacsr6pz13cvz7f6ih8v67yqj38sbvid-qtwayland-5.15.0-dev:/nix/store/wacsr6pz13cvz7f6ih8v67yqj38sbvid-qtwayland-5.15.0-dev:/nix/store/wacsr6pz13cvz7f6ih8v67yqj38sbvid-qtwayland-5.15.0-dev:/nix/store/6vwwszsgsjnh794xfmbfacm5kk94ja2r-qtdeclarative-5.15.0-dev:/nix/store/6vwwszsgsjnh794xfmbfacm5kk94ja2r-qtdeclarative-5.15.0-dev:/nix/store/6vwwszsgsjnh794xfmbfacm5kk94ja2r-qtdeclarative-5.15.0-dev:/nix/store/1rvchzwm3c96i1dikdx43h5d7krjhb1l-qtsvg-5.15.0-dev:/nix/store/1rvchzwm3c96i1dikdx43h5d7krjhb1l-qtsvg-5.15.0-dev:/nix/store/1rvchzwm3c96i1dikdx43h5d7krjhb1l-qtsvg-5.15.0-dev:/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev:/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev:/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev:/nix/store/76j9qcdl6gl6bkcjqa1mn6b8ivdf9pd9-qtserialport-5.15.0-dev:/nix/store/76j9qcdl6gl6bkcjqa1mn6b8ivdf9pd9-qtserialport-5.15.0-dev:/nix/store/76j9qcdl6gl6bkcjqa1mn6b8ivdf9pd9-qtserialport-5.15.0-dev
qmake PREFIX=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0 NIX_OUTPUT_OUT=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0 NIX_OUTPUT_DEV=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0 NIX_OUTPUT_BIN=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0 NIX_OUTPUT_DOC=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0/share/doc/qt-5.15.0 NIX_OUTPUT_QML=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0/lib/qt-5.15.0/qml NIX_OUTPUT_PLUGIN=/nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0/lib/qt-5.15.0/plugins CONFIG+=release OSCAR_QT.pro QMAKE_LRELEASE=/nix/store/z4asv7pi13zwb5wif4ibirjp0i5xv4y4-qttools-5.15.0-dev/bin/lrelease
Project ERROR: Cannot run compiler 'g++'. Output:
===================
===================
Maybe you forgot to setup the environment?
```
