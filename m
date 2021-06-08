From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.13 -> 0.3.15
Date: Tue, 08 Jun 2021 15:55:11 +0000
Message-ID: <126114.rc647579365@nixpkgs.nixlore.dev>
In-Reply-To: <126114.patch.06bf1843e0ad@nixpkgs.nixlore.dev>
References: <126114@nixpkgs.nixlore.dev> <126114.patch.06bf1843e0ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126114#discussion_r647579365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -116,29 +116,17 @@ let
> [...]
> -    sha256 = "14jxh0v3jfbw4mfjx4mcz4dd51lyq7pqvh9k8dg94539ypzjr2lj";
> +    sha256 = "1qjr02cqncv20abdp1yzr55n7smhx6h9chqvb0xbp18byynvj87w";
>    };
>  
> -  # apply https://github.com/xianyi/OpenBLAS/pull/3060 to fix a crash on arm
> -  # remove this when updating to 0.3.14 or newer
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
