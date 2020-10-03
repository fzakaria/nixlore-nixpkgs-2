From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{sseclient-py,python-nest}: init
Date: Sat, 03 Oct 2020 19:58:10 +0000
Message-ID: <98641.rc499177345@nixpkgs.nixlore.dev>
In-Reply-To: <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
References: <98641@nixpkgs.nixlore.dev> <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98641#discussion_r499177345
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5762,6 +5762,8 @@ in {
>        inherit (pkgs) pkgconfig;
>      };
>  
> +  python-nest = callPackage ../development/python-modules/python-nest { };

This should probably be above pythonnet, no?
