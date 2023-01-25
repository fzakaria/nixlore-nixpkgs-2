From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 16:05:23 +0000
Message-ID: <212282.rc1086835566@nixpkgs.nixlore.dev>
In-Reply-To: <212282.rc1086750168@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.rc1086750168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086835566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pkg-config-packages.nix b/pkgs/top-level/pkg-config-packages.nix
> @@ -0,0 +1,202 @@
> +/* A set of aliases to be used in generated expressions.
> +
> +   In case of ambiguity, this will pick a sensible default.

My intent is for this to be a slightly curated set of packages, providing defaults for lang2nix integrations. Adding multiple versions / variants / ... here will add a lot more churn and will confuse lang2nix integrations that don't have a means to pick one. I feel like this would be more suitable for a version 2.

How about I call this package set `defaultPkgConfigPackages` instead? That will leave room for a fancier implementation with a nice name.
