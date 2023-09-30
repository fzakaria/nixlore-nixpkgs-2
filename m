From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.typerep-map: Fix build
Date: Sat, 30 Sep 2023 20:27:06 +0000
Message-ID: <258206.rc1342005864@nixpkgs.nixlore.dev>
In-Reply-To: <258206.patch.8e7c07d65aff@nixpkgs.nixlore.dev>
References: <258206@nixpkgs.nixlore.dev> <258206.patch.8e7c07d65aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258206#discussion_r1342005864
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2732,4 +2732,16 @@ self: super: {
> [...]
> +  typerep-map = overrideSrc rec {
> +    src = pkgs.fetchFromGitHub {
> +      owner = "alaendle";
> +      repo = "typerep-map";
> +      rev = "444d377fac1d0941721233737ee65b631ea3d056";
> +      sha256 = "sha256-BU/BvOI920QTW9MCfQyz+8zTRa0Ayx8i6R3matzRAIs";
> +    };
> +  } super.typerep-map;

Is it possible to just jailbreak `typerep-map`?  That way we wouldn't have to just remember to remove this source override.
