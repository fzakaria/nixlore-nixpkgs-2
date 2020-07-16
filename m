From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.44.7 -> 1.45.3
Date: Thu, 16 Jul 2020 14:02:07 +0000
Message-ID: <91777.rc455809817@nixpkgs.nixlore.dev>
In-Reply-To: <91777.rc447143030@nixpkgs.nixlore.dev>
References: <91777@nixpkgs.nixlore.dev> <91777.rc447143030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91777#discussion_r455809817
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -1,9 +1,11 @@
>  { stdenv, fetchurl, pkgconfig, glib, freetype, cairo, libintl
>  , icu, graphite2, harfbuzz # The icu variant uses and propagates the non-icu one.
> +, gobject-introspection ? null
>  , ApplicationServices, CoreText
>  , withCoreText ? false
>  , withIcu ? false # recommended by upstream as default, but most don't needed and it's big
>  , withGraphite2 ? true # it is small and major distros do include it
> +, withGObject ? true # needed by pango (~0.2MiB closure size increase)

Done.
