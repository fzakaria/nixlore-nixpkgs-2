From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove long (18+ months) broken packages
Date: Thu, 17 Aug 2023 07:17:50 +0000
Message-ID: <249582.rc1296776447@nixpkgs.nixlore.dev>
In-Reply-To: <249582.rc1296487962@nixpkgs.nixlore.dev>
References: <249582@nixpkgs.nixlore.dev> <249582.rc1296487962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249582#discussion_r1296776447
X-GitHub-Login: matthiasbeyer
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

Removed that patch, because there are some other packages that depend on expressions in the atom space, and I didn't figure out whether they are broken too or not.
