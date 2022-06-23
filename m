From: "alternateved" <alternateved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: init at 4.0.0
Date: Thu, 23 Jun 2022 18:47:43 +0000
Message-ID: <178758.rc905353997@nixpkgs.nixlore.dev>
In-Reply-To: <178758.rc905263212@nixpkgs.nixlore.dev>
References: <178758@nixpkgs.nixlore.dev> <178758.rc905263212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178758#discussion_r905353997
X-GitHub-Login: alternateved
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

You are right. Next time I will use nixpkgs-fmt, I did not know this was the one used in nixpkgs. Thanks!
