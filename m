From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-option: update to nix 2.15
Date: Sun, 16 Jul 2023 17:40:17 +0000
Message-ID: <237442.rc1264719902@nixpkgs.nixlore.dev>
In-Reply-To: <237442.rc1264703664@nixpkgs.nixlore.dev>
References: <237442@nixpkgs.nixlore.dev> <237442.rc1264703664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237442#discussion_r1264719902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39482,7 +39482,7 @@ with pkgs;
>  
>    nix-melt = callPackage ../tools/nix/nix-melt { };
>  
> -  nixos-option = callPackage ../tools/nix/nixos-option { nix = nixVersions.nix_2_3; };
> +  nixos-option = callPackage ../tools/nix/nixos-option { };

Other tools extending nix have similar problems and just need to be updated when the default nix version is changed.
