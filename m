From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Tue, 09 Nov 2021 20:02:50 +0000
Message-ID: <143525.rc745971176@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc744537706@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc744537706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r745971176
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
> @@ -67,57 +67,36 @@ in stdenv.mkDerivation {
> [...]
>  
>    meta = with lib; {
>      description = "C++ API of the PyTorch machine learning framework";
>      homepage = "https://pytorch.org/";
>      license = licenses.unfree; # Includes CUDA and Intel MKL.
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ junjihashimoto ];
>      platforms = with platforms; linux ++ darwin;

Thx!
