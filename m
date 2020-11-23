From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: Rename the attribute to iproute2
Date: Mon, 23 Nov 2020 21:24:49 +0000
Message-ID: <103894.rc529005846@nixpkgs.nixlore.dev>
In-Reply-To: <103894.patch.20a9caf0a474@nixpkgs.nixlore.dev>
References: <103894@nixpkgs.nixlore.dev> <103894.patch.20a9caf0a474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103894#discussion_r529005846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17913,7 +17913,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
>  
>    iotop = callPackage ../os-specific/linux/iotop { };
>  
> -  iproute = callPackage ../os-specific/linux/iproute { };
> +  iproute2 = callPackage ../os-specific/linux/iproute { };
> +  iproute = iproute2; # Alias added 2020-11-15 (TODO: deprecate and move to pkgs/top-level/aliases.nix)

Aliases belong into aliases.nix.
