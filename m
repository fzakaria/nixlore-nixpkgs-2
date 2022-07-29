From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 29 Jul 2022 17:30:11 +0000
Message-ID: <182618.rc933482405@nixpkgs.nixlore.dev>
In-Reply-To: <182618.patch.beb1906cfcc1@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.patch.beb1906cfcc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r933482405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16998,7 +16998,7 @@ with pkgs;
>  
>    at-spi2-core = callPackage ../development/libraries/at-spi2-core { };
>  
> -  at-spi2-atk = callPackage ../development/libraries/at-spi2-atk { };
> +  at-spi2-atk = at-spi2-core;

Should we move this to aliases?
