From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generic: init at v0.1
Date: Mon, 10 Aug 2020 14:17:18 +0000
Message-ID: <95059.rc467935292@nixpkgs.nixlore.dev>
In-Reply-To: <95059.patch.c63ece099885@nixpkgs.nixlore.dev>
References: <95059@nixpkgs.nixlore.dev> <95059.patch.c63ece099885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95059#discussion_r467935292
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -24,5 +24,7 @@ let
>      agda-categories = callPackage ../development/libraries/agda/agda-categories { };
>  
>      cubical = callPackage ../development/libraries/agda/cubical { };
> +
> +    generic = callPackage ../development/libraries/agda/generic { };

Given the repo name and folder structure, should that maybe be upper case?
