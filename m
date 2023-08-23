From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ultrastardx: 2023.6.0 -> 2023.6.0
Date: Wed, 23 Aug 2023 12:55:48 +0000
Message-ID: <250959.rc1302974432@nixpkgs.nixlore.dev>
In-Reply-To: <250959.patch.3a47189ab8e1@nixpkgs.nixlore.dev>
References: <250959@nixpkgs.nixlore.dev> <250959.patch.3a47189ab8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250959#discussion_r1302974432
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
> @@ -29,14 +29,14 @@ let
> [...]
> +  version = "2023.6.0";
>    src = fetchFromGitHub {
>      owner = "UltraStar-Deluxe";
>      repo = "USDX";
> -    rev = "d49e916705092f3d765d85d276b283b9e7e232a6";
> -    sha256 = "0sdcz2vc8i2z50nj7zbkdpxx2mvx0m0927lfsj7d7qr0p8vkm0wa";
> +    rev = "v2023.6.0";
> +    sha256 = "sha256-JZ+QBRJmFIJIrE7G3mxK5YXxHUVhjfSvPaQvSirnVKo=";

```suggestion
    hash = "sha256-JZ+QBRJmFIJIrE7G3mxK5YXxHUVhjfSvPaQvSirnVKo=";
```
