From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gd: enable AVIF support
Date: Wed, 09 Feb 2022 12:29:47 +0000
Message-ID: <158698.rc802610340@nixpkgs.nixlore.dev>
In-Reply-To: <158698.patch.97c44a4b0745@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev> <158698.patch.97c44a4b0745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698#discussion_r802610340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
> @@ -41,8 +42,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoconf automake pkg-config ];
>  
> -  buildInputs = [ zlib fontconfig freetype ];
> -  propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm ];
> +  buildInputs =
> +    [ zlib fontconfig freetype libpng libjpeg libwebp libtiff libXpm libavif ];

```suggestion
  buildInputs = [ zlib fontconfig freetype libpng libjpeg libwebp libtiff libXpm libavif ];
```
