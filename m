From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] discourse: 2.7.7 -> 2.7.8, update plugins
Date: Thu, 23 Sep 2021 19:22:02 +0000
Message-ID: <139201.rc715086920@nixpkgs.nixlore.dev>
In-Reply-To: <139201.rc715072007@nixpkgs.nixlore.dev>
References: <139201@nixpkgs.nixlore.dev> <139201.rc715072007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139201#discussion_r715086920
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -2,20 +2,21 @@
>  , fetchFromGitHub, bundlerEnv, callPackage
>  
>  , ruby, replace, gzip, gnutar, git, cacert, util-linux, gawk
> -, imagemagick, optipng, pngquant, libjpeg, jpegoptim, gifsicle, libpsl
> -, redis, postgresql, which, brotli, procps, rsync, nodePackages, v8
> +, imagemagick, optipng, pngquant, libjpeg, jpegoptim, gifsicle, jhead
> +, libpsl, redis, postgresql, which, brotli, procps, rsync
> +, nodePackages, v8

Yeah, it it would be, but the list would also be much longer, so it's a trade-off. I don't think the dependencies are updated frequently enough that the slight ugliness is cause for concern. If that changes, however, it could be worth rewriting it.
