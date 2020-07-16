From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.44.7 -> 1.45.3
Date: Thu, 16 Jul 2020 16:09:57 +0000
Message-ID: <91777.rc455903473@nixpkgs.nixlore.dev>
In-Reply-To: <91777.rc455870363@nixpkgs.nixlore.dev>
References: <91777@nixpkgs.nixlore.dev> <91777.rc455870363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91777#discussion_r455903473
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -34,15 +35,17 @@ stdenv.mkDerivation {
> [...]
>  
>    nativeBuildInputs = [ pkgconfig libintl ];
>  
> -  buildInputs = [ glib freetype cairo ] # recommended by upstream
> -    ++ stdenv.lib.optionals withCoreText [ ApplicationServices CoreText ];
> +  buildInputs =
> +    [ glib freetype cairo  # recommended by upstream
> +      gobject-introspection

Fixed, thanks.
