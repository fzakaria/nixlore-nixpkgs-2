From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.13 -> 0.3.15
Date: Fri, 07 May 2021 15:08:22 +0000
Message-ID: <122035.rc628287547@nixpkgs.nixlore.dev>
In-Reply-To: <122035.patch.1c26edbf8daf@nixpkgs.nixlore.dev>
References: <122035@nixpkgs.nixlore.dev> <122035.patch.1c26edbf8daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122035#discussion_r628287547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -116,27 +116,17 @@ let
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
