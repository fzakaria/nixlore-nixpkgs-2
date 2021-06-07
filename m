From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.13 -> 0.3.15
Date: Mon, 07 Jun 2021 21:56:55 +0000
Message-ID: <126114.rc646968139@nixpkgs.nixlore.dev>
In-Reply-To: <126114.rc646967555@nixpkgs.nixlore.dev>
References: <126114@nixpkgs.nixlore.dev> <126114.rc646967555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126114#discussion_r646968139
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -116,15 +116,15 @@ let
> [...]
>      owner = "xianyi";
>      repo = "OpenBLAS";
>      rev = "v${version}";
> -    sha256 = "14jxh0v3jfbw4mfjx4mcz4dd51lyq7pqvh9k8dg94539ypzjr2lj";
> +    sha256 = "1qjr02cqncv20abdp1yzr55n7smhx6h9chqvb0xbp18byynvj87w";
>    };
>  
>    # apply https://github.com/xianyi/OpenBLAS/pull/3060 to fix a crash on arm

also, can you change the commit message format? https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes is the standard.
