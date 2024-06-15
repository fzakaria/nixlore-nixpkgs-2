From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] posy-cursors: init at 1.6
Date: Sat, 15 Jun 2024 10:54:17 +0000
Message-ID: <253172.rc1641024801@nixpkgs.nixlore.dev>
In-Reply-To: <253172.r2120326313@nixpkgs.nixlore.dev>
References: <253172@nixpkgs.nixlore.dev> <253172.r2120326313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253172#discussion_r1641024801
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30044,6 +30044,8 @@ with pkgs;
>  
>    polytopes_db = callPackage ../data/misc/polytopes_db { };
>  
> +  posy-cursors = callPackage ../data/icons/posy-cursors { };

please use pkgs/by-name, for more info please view pkgs/by-name/README.md
