From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: init at 4.0.0
Date: Thu, 23 Jun 2022 16:59:25 +0000
Message-ID: <178758.rc905263212@nixpkgs.nixlore.dev>
In-Reply-To: <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
References: <178758@nixpkgs.nixlore.dev> <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178758#discussion_r905263212
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
> @@ -0,0 +1,90 @@
> +{ stdenv, lib, fetchurl, autoPatchelfHook, dpkg, makeWrapper, alsa-lib, atk
> +, at-spi2-atk, at-spi2-core, cairo, cups, dbus, expat, ffmpeg, fontconfig
> +, freetype, gtk3, libdbusmenu, libuuid, libnotify, libsecret, libdrm, mesa, nss
> +, libxkbcommon, libpulseaudio, gdk-pixbuf, glib, systemd, pango
> +, libappindicator-gtk3, xorg, xdg-utils }:

```suggestion
{ lib
, stdenv
, fetchurl
, autoPatchelfHook
, dpkg
, makeWrapper
, alsa-lib
, atk
, at-spi2-atk
, at-spi2-core
, cairo
, cups
, dbus
, expat
, ffmpeg
, fontconfig
, freetype
, gtk3
, libdbusmenu
, libuuid
, libnotify
, libsecret
, libdrm
, mesa
, nss
, libxkbcommon
, libpulseaudio
, gdk-pixbuf
, glib
, systemd
, pango
, libappindicator-gtk3
, xorg
, xdg-utils
}:
```
Don't worry about this being too long
