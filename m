From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk/openjfx: bumps
Date: Mon, 12 Dec 2022 14:59:13 +0000
Message-ID: <205169.rc1045938262@nixpkgs.nixlore.dev>
In-Reply-To: <205169.rc1045286257@nixpkgs.nixlore.dev>
References: <205169@nixpkgs.nixlore.dev> <205169.rc1045286257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205169#discussion_r1045938262
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -1,35 +1,27 @@
> [...]
> +      owner = "openjdk";
> +      repo = "jfx${major}u";
> +      rev = repover;
> +      sha256 = "sha256-uKb6k+tIFdwy1BYiHWeGmKNz82X4CZjFlGYqLDpSFY0=";
>      };
>  
> -    buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg_4-headless ];
> +    buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg_4-headless icu68 ];

CC @SuperSandro2000.
