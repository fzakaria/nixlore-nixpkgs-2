From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauerbraten: add desktop-icon
Date: Mon, 22 Nov 2021 15:09:33 +0000
Message-ID: <145445.rc754368654@nixpkgs.nixlore.dev>
In-Reply-To: <145445.patch.fb7be3d99891@nixpkgs.nixlore.dev>
References: <145445@nixpkgs.nixlore.dev> <145445.patch.fb7be3d99891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145445#discussion_r754368654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sauerbraten/default.nix b/pkgs/games/sauerbraten/default.nix
> @@ -13,26 +21,47 @@ stdenv.mkDerivation rec {
> [...]
> +    SDL2_mixer
> +    SDL2_image
>      zlib
>    ];
>  
>    sourceRoot = "source/src";
>  
> +  enableParallelBuilding = true; #

```suggestion
  enableParallelBuilding = true;
```
