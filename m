From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 04:18:58 +0000
Message-ID: <120289.rc618927358@nixpkgs.nixlore.dev>
In-Reply-To: <120289.patch.b552e4ada4f7@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.patch.b552e4ada4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r618927358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -12,22 +13,27 @@ buildPythonPackage rec {
>    };
>  
>    postPatch = ''
> -   substituteInPlace setup.py \
> -     --replace "loguru==0.4.1" "loguru~=0.5.0"
> +    substituteInPlace setup.py \
> +      --replace "loguru==0.4.1" "loguru~=0.5.0"

This needs an update.
