From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] boost: bump default version to 1.7x
Date: Fri, 04 Jun 2021 14:06:14 +0000
Message-ID: <120259.rc645598560@nixpkgs.nixlore.dev>
In-Reply-To: <120259.patch.62f24d0c5711@nixpkgs.nixlore.dev>
References: <120259@nixpkgs.nixlore.dev> <120259.patch.62f24d0c5711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120259#discussion_r645598560
X-GitHub-Login: SuperSandro2000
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

I am not sure about this change. It is probably going to break a lot and I can't really test it right now because my usual test packages are not building on staging.
