From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xrandr: 1.5.0 -> 1.5.1
Date: Mon, 23 Nov 2020 19:00:35 +0000
Message-ID: <104056.rc528929276@nixpkgs.nixlore.dev>
In-Reply-To: <104056.patch.598d5190fa4e@nixpkgs.nixlore.dev>
References: <104056@nixpkgs.nixlore.dev> <104056.patch.598d5190fa4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104056#discussion_r528929276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2744,11 +2744,11 @@ lib.makeScope newScope (self: with self; {
> [...]
>    xrandr = callPackage ({ stdenv, pkgconfig, fetchurl, libX11, xorgproto, libXrandr, libXrender }: stdenv.mkDerivation {
> -    name = "xrandr-1.5.0";
> +    name = "xrandr-1.5.1";
>      builder = ./builder.sh;
>      src = fetchurl {
> -      url = "mirror://xorg/individual/app/xrandr-1.5.0.tar.bz2";
> -      sha256 = "1kaih7rmzxr1vp5a5zzjhm5x7dn9mckya088sqqw026pskhx9ky1";
> +      url = "mirror://xorg/individual/app/xrandr-1.5.1.tar.xz";

```suggestion
      url = "mirror://xorg/individual/app/${name}.tar.xz";
```
