From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] boost: bump default version to 1.7x
Date: Tue, 15 Jun 2021 00:52:28 +0000
Message-ID: <120259.rc651370262@nixpkgs.nixlore.dev>
In-Reply-To: <120259.rc645598560@nixpkgs.nixlore.dev>
References: <120259@nixpkgs.nixlore.dev> <120259.rc645598560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120259#discussion_r651370262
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

I have a quite beefy remote build farm available but I can't build 5000+ packages. I don't know how we should continue with this PR.

@jonringer can you assist?
