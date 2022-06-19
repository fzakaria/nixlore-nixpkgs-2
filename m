From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spr: init at 1.3.2
Date: Sun, 19 Jun 2022 09:24:00 +0000
Message-ID: <178168.rc901075372@nixpkgs.nixlore.dev>
In-Reply-To: <178168.rc901015412@nixpkgs.nixlore.dev>
References: <178168@nixpkgs.nixlore.dev> <178168.rc901015412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178168#discussion_r901075372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16341,6 +16341,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles {};
>  
> +  spr = callPackage ../development/tools/spr {};

yeah, thats fine.
