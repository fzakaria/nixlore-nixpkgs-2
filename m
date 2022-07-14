From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Imagemagick: modernize package options
Date: Thu, 14 Jul 2022 21:18:47 +0000
Message-ID: <181459.rc921580315@nixpkgs.nixlore.dev>
In-Reply-To: <181459.rc921445659@nixpkgs.nixlore.dev>
References: <181459@nixpkgs.nixlore.dev> <181459.rc921445659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181459#discussion_r921580315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27781,66 +27781,64 @@ with pkgs;
> [...]
> +    openjpegSupport = false;
> +    libwebpSupport = false;
> +    libheifSupport = false;
>    });
>  
> -  imagemagick = lowPrio (imagemagickBig.override {
> -    ghostscript = null;
> +  imagemagick = lowPrio (callPackage ../applications/graphics/ImageMagick/7.0.nix {

Way ahead of you. :) https://github.com/NixOS/nixpkgs/pull/181454
