From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebro: init at 0.11.0
Date: Sat, 29 Jun 2024 03:48:52 +0000
Message-ID: <221238.rc1659516087@nixpkgs.nixlore.dev>
In-Reply-To: <221238.r2149231635@nixpkgs.nixlore.dev>
References: <221238@nixpkgs.nixlore.dev> <221238.r2149231635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221238#discussion_r1659516087
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -398,6 +398,8 @@ with pkgs;
>  
>    cereal = callPackage ../development/libraries/cereal { };
>  
> +  cerebro = callPackage ../applications/misc/cerebro { };

please move to `pkgs/by-name`, and remove this line
