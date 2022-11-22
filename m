From: "jcarrag" <jcarrag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] react-native-debugger: fix rpath
Date: Tue, 22 Nov 2022 18:00:21 +0000
Message-ID: <193191.rc1029666415@nixpkgs.nixlore.dev>
In-Reply-To: <193191.rc1028560393@nixpkgs.nixlore.dev>
References: <193191@nixpkgs.nixlore.dev> <193191.rc1028560393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193191#discussion_r1029666415
X-GitHub-Login: jcarrag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
> @@ -1,5 +1,6 @@
> -{ lib, stdenv, fetchurl, unzip, cairo, xorg, gdk-pixbuf, fontconfig, pango, gnome, atk, at-spi2-atk, at-spi2-core
> -, gtk3, glib, freetype, dbus, nss, nspr, alsa-lib, cups, expat, udev, makeDesktopItem
> +{ lib , stdenv , fetchurl , unzip , cairo , xorg , gdk-pixbuf , fontconfig , pango , gnome , atk , at-spi2-atk , at-spi2-core
> +, gtk3 , glib , freetype , dbus , nss , nspr , alsa-lib , cups , expat , udev , makeDesktopItem , libdrm , libxkbcommon , mesa
> +, makeWrapper
>  }:

Thanks for the review @SuperSandro2000 !
