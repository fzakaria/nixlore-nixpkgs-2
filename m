From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dbus-broker: 29 -> 31, use external c-util dependencies
Date: Fri, 17 Jun 2022 11:48:10 +0000
Message-ID: <173007.rc900042798@nixpkgs.nixlore.dev>
In-Reply-To: <173007.patch.35cb05a15110@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev> <173007.patch.35cb05a15110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007#discussion_r900042798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -374,6 +374,20 @@ with pkgs;
> [...]
> +
> +  c-rbtree = callPackage ../development/libraries/c-util/c-rbtree { };
> +
> +  c-shquote = callPackage ../development/libraries/c-util/c-shquote { };
> +
> +  c-ini = callPackage ../development/libraries/c-util/c-ini { };
> +
> +  c-dvar = callPackage ../development/libraries/c-util/c-dvar { };

This should besorted alphabetical.
