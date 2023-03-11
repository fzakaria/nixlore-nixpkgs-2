From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf1: init at 1.100.14
Date: Sat, 11 Mar 2023 16:33:55 +0000
Message-ID: <220665.rc1133117481@nixpkgs.nixlore.dev>
In-Reply-To: <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
References: <220665@nixpkgs.nixlore.dev> <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220665#discussion_r1133117481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf1/default.nix b/pkgs/applications/misc/polar-bookshelf1/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, dpkg, wrapGAppsHook, autoPatchelfHook
> +, gtk3, cairo, pango, atk, gdk-pixbuf, glib
> +, at-spi2-atk, dbus, libX11, libxcb, libXi
> +, libXcursor, libXdamage, libXrandr, libXcomposite
> +, libXext, libXfixes, libXrender, libXtst, libXScrnSaver
> +, nss, nspr, alsaLib, cups, fontconfig, expat
> +, libudev0-shim, glibc, curl, openssl, libnghttp2, gsettings-desktop-schemas
> +}:

```suggestion
{ lib
, stdenv
, fetchurl
# From here, put all in asciibetical order
, makeWrapper
, dpkg
, wrapGAppsHook
, autoPatchelfHook
, gtk3
, cairo
, pango
, atk
, gdk-pixbuf
, glib
, at-spi2-atk
, dbus
, libX11
, libxcb
, libXi
, libXcursor
, libXdamage
, libXrandr
, libXcomposite
, libXext
, libXfixes
, libXrender
, libXtst
, libXScrnSaver
, nss
, nspr
, alsa-lib
, cups
, fontconfig
, expat
, libudev0-shim
, glibc
, curl
, openssl
, libnghttp2
, gsettings-desktop-schemas
}:
```
