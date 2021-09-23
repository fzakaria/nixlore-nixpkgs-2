From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Thu, 23 Sep 2021 19:25:21 +0000
Message-ID: <139193.rc715089168@nixpkgs.nixlore.dev>
In-Reply-To: <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r715089168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
> @@ -0,0 +1,109 @@
> +{ stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
> +  , gnome2, xorg
> +  , libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
> +  , libpulseaudio
> +  , SDL2, xorg_sys_opengl, libGL
> +}:
> +let
> +

```suggestion
{ stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
, gnome2, xorg
, libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
, libpulseaudio
, SDL2, xorg_sys_opengl, libGL
}:
let
```
