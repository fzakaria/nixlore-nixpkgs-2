From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simple-di: bring up to standard
Date: Thu, 11 Nov 2021 23:36:22 +0000
Message-ID: <143306.rc747884319@nixpkgs.nixlore.dev>
In-Reply-To: <143306.rc747533297@nixpkgs.nixlore.dev>
References: <143306@nixpkgs.nixlore.dev> <143306.rc747533297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143306#discussion_r747884319
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8470,7 +8470,7 @@ in {
>  
>    simplekml = callPackage ../development/python-modules/simplekml { };
>  
> -  simple_di = callPackage ../development/python-modules/simple_di { };
> +  simple-di = callPackage ../development/python-modules/simple_di { };

There seem to be quite a few directories that have underscores in them; should those be normalized as well?
