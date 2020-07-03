From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Fri, 03 Jul 2020 10:56:35 +0000
Message-ID: <92152.rc449521760@nixpkgs.nixlore.dev>
In-Reply-To: <92152.rc449515623@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev> <92152.rc449515623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#discussion_r449521760
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
>      ];
>    };
>  
> -  # TODO: needs to tweak Makefile-fonts to avoid download fonts
> -  doCheck = false; /*stdenv.targetPlatform == stdenv.hostPlatform
> +  /*
> +  stdenv.targetPlatform == stdenv.hostPlatform

I assumed this was only being set at all because the default was true. I'll correct that.
