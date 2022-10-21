From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Fri, 21 Oct 2022 15:43:11 +0000
Message-ID: <196817.rc1001940820@nixpkgs.nixlore.dev>
In-Reply-To: <196817.patch.d1a4e0784baa@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.patch.d1a4e0784baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1001940820
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27163,9 +27163,7 @@ with pkgs;
>  
>    bonzomatic = callPackage ../applications/editors/bonzomatic { };
>  
> -  bottles = callPackage ../applications/misc/bottles {
> -    wine = wineWowPackages.minimal;

Can this be kept, but null by default (or something similar), so that one can easily override bottles if wine is required?
