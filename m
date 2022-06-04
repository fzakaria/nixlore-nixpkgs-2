From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20211223.2.37be4c3 -> 20220503.1550.0f35faa
Date: Sat, 04 Jun 2022 13:15:33 +0000
Message-ID: <174275.rc889529858@nixpkgs.nixlore.dev>
In-Reply-To: <174275.patch.1711b3068717@nixpkgs.nixlore.dev>
References: <174275@nixpkgs.nixlore.dev> <174275.patch.1711b3068717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174275#discussion_r889529858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35380,12 +35380,12 @@ with pkgs;
>  
>    btcdeb = callPackage ../applications/blockchains/btcdeb { };
>  
> -  inherit (callPackage ../applications/networking/instant-messengers/jami {
> +  jami = callPackage ../applications/networking/instant-messengers/jami {

Looks to me like we want to use callPackages
