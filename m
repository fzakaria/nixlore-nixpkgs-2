From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 14 Sep 2023 17:53:17 +0000
Message-ID: <235226.rc1326331561@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.08b7a4640267@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.08b7a4640267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1326331561
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29299,6 +29299,10 @@ with pkgs;
>  
>    cascadia-code = callPackage ../data/fonts/cascadia-code { };
>  
> +  catboost = callPackage ../development/libraries/catboost {
> +    inherit (llvmPackages_12) stdenv;

A brief comment explaining why `_12` and when to bump?
