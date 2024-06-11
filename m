From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmo: init at 0.18.4
Date: Tue, 11 Jun 2024 21:42:52 +0000
Message-ID: <257247.rc1635511476@nixpkgs.nixlore.dev>
In-Reply-To: <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev> <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247#discussion_r1635511476
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20890,6 +20890,8 @@ with pkgs;
>  
>    cog = callPackage ../development/web/cog { };
>  
> +  cosmo = callPackage ../development/tools/cosmo { };

please migrate to by-name
