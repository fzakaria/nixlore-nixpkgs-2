From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] discourse: 2.7.7 -> 2.7.8, update plugins
Date: Thu, 23 Sep 2021 18:59:19 +0000
Message-ID: <139201.rc715072007@nixpkgs.nixlore.dev>
In-Reply-To: <139201.patch.ed8c4e01d985@nixpkgs.nixlore.dev>
References: <139201@nixpkgs.nixlore.dev> <139201.patch.ed8c4e01d985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139201#discussion_r715072007
X-GitHub-Login: SuperSandro2000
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

If the inputs would be one per line you would have a very nice diff.
