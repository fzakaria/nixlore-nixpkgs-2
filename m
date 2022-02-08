From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gd: enable AVIF support
Date: Tue, 08 Feb 2022 22:36:50 +0000
Message-ID: <158698.rc802117680@nixpkgs.nixlore.dev>
In-Reply-To: <158698.rc802008169@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev> <158698.rc802008169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698#discussion_r802117680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
> @@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoconf automake pkg-config ];
>  
>    buildInputs = [ zlib fontconfig freetype ];
> -  propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm ];
> +  propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm libavif ];

It appears they have been introduced in https://github.com/NixOS/nixpkgs/commit/8b2fc35987e62c079fd50980782495360039a9c1. Not really much of context. I would move them to `buildInputs` as well.
