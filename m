From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 06:19:02 +0000
Message-ID: <192041.rc976076075@nixpkgs.nixlore.dev>
In-Reply-To: <192041.rc975792187@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.rc975792187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r976076075
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/default.nix b/pkgs/tools/games/minecraft/optifine/default.nix
> @@ -1,67 +1,10 @@
> [...]
> -
> -  optifine_1_7_10 = callPackage ./generic.nix {
> -    version = "1.7.10_HD_U_E7";
> -    sha256 = "sha256-i82dg94AGgWR9JgQXzafBwxH0skZJ3TVpbafZG5E+rQ=";
> -  };
> -}
> +recurseIntoAttrs (
> +  builtins.mapAttrs

Done!
