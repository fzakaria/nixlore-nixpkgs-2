From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 04:05:17 +0000
Message-ID: <90282.rc549560396@nixpkgs.nixlore.dev>
In-Reply-To: <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r549560396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -62,7 +62,7 @@ let
>        sha256 = "0axxw04fyz6jlfqd0kp7hdrqa0li31sx1pbipf2j5qp9wvqicsay";
>      };
>  
> -    buildInputs = [ unzip libjpeg zlib libvorbis curl ]
> +    buildInputs = [ unzip libjpeg zlib gmp libvorbis libtheora curl libpng freetype ]

Are freetype, libtheora and so on really needed as buildInput for the dedicated server as well?
