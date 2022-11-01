From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 01 Nov 2022 23:08:13 +0000
Message-ID: <196817.rc1010983489@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1010978611@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1010978611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1010983489
X-GitHub-Login: SuperSamus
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

You can find the reasoning in the thread. I'll revert this if you don't agree.
