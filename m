From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-packages: add functional-linear-algebra library at v0.1
Date: Thu, 15 Oct 2020 07:50:49 +0000
Message-ID: <100466.rc505289829@nixpkgs.nixlore.dev>
In-Reply-To: <100466.patch.c78dc9cf5be4@nixpkgs.nixlore.dev>
References: <100466@nixpkgs.nixlore.dev> <100466.patch.c78dc9cf5be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100466#discussion_r505289829
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -25,6 +25,10 @@ let
>  
>      cubical = callPackage ../development/libraries/agda/cubical { };
>  
> +    functional-linear-algebra = callPackage
> +      ../development/libraries/agda/functional-linear-algebra { };
> +
>      generic = callPackage ../development/libraries/agda/generic { };
> +

I guess that extra line is accidental :sweat_smile: can you remove it?
