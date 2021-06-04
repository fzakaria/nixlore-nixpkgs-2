From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] boost: bump default version to 1.7x
Date: Fri, 04 Jun 2021 20:33:10 +0000
Message-ID: <120259.rc645834305@nixpkgs.nixlore.dev>
In-Reply-To: <120259.rc645598560@nixpkgs.nixlore.dev>
References: <120259@nixpkgs.nixlore.dev> <120259.rc645598560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120259#discussion_r645834305
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13442,7 +13442,7 @@ in
>    boost174 = callPackage ../development/libraries/boost/1.74.nix { };
>    boost175 = callPackage ../development/libraries/boost/1.75.nix { };
>    boost17x = boost175;
> -  boost = boost16x;
> +  boost = boost17x;

I've had a hard time testing this due to the sheer number of packages that need to be re-built. If someone with the storage space and will to do a comprehensive nixpkgs-review test on it (or some other mechanism of seeing what packages are broken), I can do a regex replace boost -> boost16x for anything that wont build with the newer version.
