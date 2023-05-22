From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.10 -> 2.2.11
Date: Mon, 22 May 2023 17:29:03 +0000
Message-ID: <233085.rc1200816699@nixpkgs.nixlore.dev>
In-Reply-To: <233085.patch.9258734d718d@nixpkgs.nixlore.dev>
References: <233085@nixpkgs.nixlore.dev> <233085.patch.9258734d718d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233085#discussion_r1200816699
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -57,30 +68,39 @@ in stdenv.mkDerivation rec {
> [...]
>      "-DSDL2_MIXER_INCLUDE_DIR=${lib.getDev SDL2_mixer}/include/SDL2"
> -    "-DSDL2_INCLUDE_DIR=${lib.getDev SDL2}/include/SDL2"
> +    "-DSDL2_INCLUDE_DIR=${lib.getDev SDL2.dev}/include/SDL2"
>    ];
>  
>    patches = [
> -    ./wadlocation.patch
> +    ./cmake.patch

Could you leave a short comment about what this patch does?
