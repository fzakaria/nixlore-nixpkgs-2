From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 7.1.1 -> core@2020.4.2
Date: Tue, 10 Nov 2020 09:38:47 +0000
Message-ID: <103251.rc520420242@nixpkgs.nixlore.dev>
In-Reply-To: <103251.patch.d6678ac9b419@nixpkgs.nixlore.dev>
References: <103251@nixpkgs.nixlore.dev> <103251.patch.d6678ac9b419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103251#discussion_r520420242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
> @@ -1,9 +1,46 @@
> -{ stdenv, makeWrapper, fetchurl, dpkg, alsaLib, atk, cairo, cups, dbus, expat
> -, fontconfig, freetype, gdk-pixbuf, glib, gnome2, pango, nspr, nss, gtk3, gtk2
> -, at-spi2-atk, gsettings-desktop-schemas, gobject-introspection, wrapGAppsHook
> -, libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
> -, libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, nghttp2
> -, libudev0-shim, glibc, curl, openssl, autoPatchelfHook }:
> +{ stdenv

Any changes here? I don't feel like comparing 42 dependencies to find the one that changed.
