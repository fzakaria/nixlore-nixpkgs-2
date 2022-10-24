From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Mon, 24 Oct 2022 09:32:07 +0000
Message-ID: <197304.rc1003096341@nixpkgs.nixlore.dev>
In-Reply-To: <197304.rc1002782019@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev> <197304.rc1002782019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#discussion_r1003096341
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18578,7 +18574,9 @@ with pkgs;
>      ffmpeg = ffmpeg_5;
>    };
>  
> -  ffmpegthumbnailer = callPackage ../development/libraries/ffmpegthumbnailer { };
> +  ffmpegthumbnailer = callPackage ../development/libraries/ffmpegthumbnailer {
> +    ffmpeg = ffmpeg-headless;
> +  };

Done. I've updated `navidrome` and `unpaper` too.
