From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Wed, 30 Dec 2020 16:32:50 +0000
Message-ID: <106888.rc550253506@nixpkgs.nixlore.dev>
In-Reply-To: <106888.patch.952df7049b49@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev> <106888.patch.952df7049b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#discussion_r550253506
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -13,10 +13,14 @@
> [...]
> +    url = "https://developer.download.nvidia.com/redist/optix/v7.0/OptiX-7.0.0-include.zip";
> +    sha256 = "1b3ccd3197anya2bj3psxdrvrpfgiwva5zfv2xmyrl73nb2dvfr7";
> +  };
>  
> -let python = python3Packages.python; in
> -
> -stdenv.mkDerivation rec {
> +in stdenv.mkDerivation rec {

Minor suggestion, which reduces number of modified lines by 1

```suggestion
in
stdenv.mkDerivation rec {
```
