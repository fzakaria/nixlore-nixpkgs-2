From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: rename to scala_3
Date: Sun, 20 Aug 2023 15:11:50 +0000
Message-ID: <171641.rc1299393430@nixpkgs.nixlore.dev>
In-Reply-To: <171641.patch.30b459c377d1@nixpkgs.nixlore.dev>
References: <171641@nixpkgs.nixlore.dev> <171641.patch.30b459c377d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171641#discussion_r1299393430
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13805,6 +13803,9 @@ with pkgs;
>    scala_2_11 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.11"; jre = jdk8; };
>    scala_2_12 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.12"; };
>    scala_2_13 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.13"; };
> +  scala_3 = callPackage ../development/compilers/scala { };
> +  # deprecated
> +  dotty = scala_3;

This should have been added to `pkgs/top-level/aliases.nix`, see https://github.com/NixOS/nixos-search/issues/680
