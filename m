From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: unbreak on darwin
Date: Fri, 08 Jul 2022 12:27:59 +0000
Message-ID: <180669.rc916768418@nixpkgs.nixlore.dev>
In-Reply-To: <180669.rc916750855@nixpkgs.nixlore.dev>
References: <180669@nixpkgs.nixlore.dev> <180669.rc916750855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180669#discussion_r916768418
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
> @@ -1,4 +1,4 @@
> -{ mkDerivation, lib, fetchFromGitHub, qtwebkit, qtsvg, qtxmlpatterns
> +{ stdenv, mkDerivation, lib, fetchFromGitHub, qtwebkit, qtsvg, qtxmlpatterns
>  , fontconfig, freetype, libpng, zlib, libjpeg
>  , openssl, libX11, libXext, libXrender }:

Fixed
