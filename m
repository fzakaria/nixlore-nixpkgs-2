From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Sat, 12 Nov 2022 22:10:43 +0000
Message-ID: <196817.rc1020811989@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1010978611@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1010978611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1020811989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27405,7 +27405,7 @@ with pkgs;
>    bonzomatic = callPackage ../applications/editors/bonzomatic { };
>  
>    bottles = callPackage ../applications/misc/bottles {
> -    wine = wineWowPackages.minimal;
> +    wine = null;

If we want to disable features we should not remove a particular packages but use a boolean which is way nicer.
