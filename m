From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafx2: 2.4.2035 -> 2.8.3091
Date: Thu, 04 May 2023 04:38:22 +0000
Message-ID: <226785.rc1184533168@nixpkgs.nixlore.dev>
In-Reply-To: <226785.rc1183743520@nixpkgs.nixlore.dev>
References: <226785@nixpkgs.nixlore.dev> <226785.rc1183743520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226785#discussion_r1184533168
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
> @@ -1,29 +1,23 @@
> [...]
> +    url = "https://pulkomandy.tk/projects/GrafX2/downloads/65";
> +    name = "${pname}-${version}.tar.gz";
> +    sha256 = "sha256-KdY7GUhQp/Q7t/ktLPGxI66ZHy2gDAffn2yB5pmcJCM=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ SDL SDL_image SDL_ttf libpng zlib lua5 ];
> +  buildInputs = [ SDL SDL_image SDL_ttf libpng libtiff zlib lua5 fontconfig ];

Done.
