From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove long (18+ months) broken packages
Date: Wed, 16 Aug 2023 22:11:45 +0000
Message-ID: <249582.rc1296487962@nixpkgs.nixlore.dev>
In-Reply-To: <249582.patch.1d4dbdd07b91@nixpkgs.nixlore.dev>
References: <249582@nixpkgs.nixlore.dev> <249582.patch.1d4dbdd07b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249582#discussion_r1296487962
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30320,7 +30314,7 @@ with pkgs;
>  
>    atomPackages = dontRecurseIntoAttrs (callPackage ../applications/editors/atom { });
>  
> -  inherit (atomPackages) atom atom-beta;
> +  inherit (atomPackages) atom;

This is what's erroring, you removed the source for atom but not atom, only atom-beta
