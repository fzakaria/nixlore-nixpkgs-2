From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.10 -> 2.2.11
Date: Mon, 22 May 2023 20:36:22 +0000
Message-ID: <233085.rc1201044947@nixpkgs.nixlore.dev>
In-Reply-To: <233085.rc1200816699@nixpkgs.nixlore.dev>
References: <233085@nixpkgs.nixlore.dev> <233085.rc1200816699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233085#discussion_r1201044947
X-GitHub-Login: donovanglover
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

Sure! I simplified the patch since it didn't need to be a full revert and added a comment above it.
