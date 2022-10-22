From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sat, 22 Oct 2022 12:36:14 +0000
Message-ID: <195606.rc1002458360@nixpkgs.nixlore.dev>
In-Reply-To: <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1002458360
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -230,48 +216,52 @@ let
> [...]
>    };
>  
> -  crystal_1_2 = generic {
> -    version = "1.2.2";
> -    sha256 = "sha256-nyOXhsutVBRdtJlJHe2dALl//BUXD1JeeQPgHU4SwiU=";
> -    binary = if isAarch64Darwin then binaryCrystal_1_2 else crystal_1_1;
> +  crystal_1_6 = generic {
> +    version = "1.6.0";

and 1.6.1 is out
