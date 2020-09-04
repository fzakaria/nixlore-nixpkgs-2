From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.aioitertools: init at 0.7.0
Date: Fri, 04 Sep 2020 14:53:15 +0000
Message-ID: <95828.rc483668969@nixpkgs.nixlore.dev>
In-Reply-To: <95828.patch.fa2bc8d6d13a@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev> <95828.patch.fa2bc8d6d13a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828#discussion_r483668969
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -180,6 +180,8 @@ in {
>  
>    agate-sql = callPackage ../development/python-modules/agate-sql { };
>  
> +  aioitertools = callPackage ../development/python-modules/aioitertools { };
> +

this should be further down, specifically, after the `aioh` entries
