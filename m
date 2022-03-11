From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbx: 0.4.1
Date: Fri, 11 Mar 2022 22:50:58 +0000
Message-ID: <163709.rc825176228@nixpkgs.nixlore.dev>
In-Reply-To: <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev> <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709#discussion_r825176228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2080,6 +2080,8 @@ in {
>  
>    dbutils = callPackage ../development/python-modules/dbutils { };
>  
> +  dbx = callPackage ../development/python-modules/dbx { };

This should only exist in all-packages if it won't be used as a module.
