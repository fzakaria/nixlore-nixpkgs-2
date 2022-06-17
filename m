From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:44:03 +0000
Message-ID: <177735.rc899957483@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.65b1eefdd15f@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.65b1eefdd15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899957483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1177,6 +1177,8 @@ in {
>  
>    basemap = callPackage ../development/python-modules/basemap { };
>  
> +  baserow = callPackage ../servers/baserow { };

This should be outside of pythonPackages which gives us the option to overwrite inputs
