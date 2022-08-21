From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 21 Aug 2022 22:41:35 +0000
Message-ID: <168787.rc950909670@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.864b23a4f915@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.864b23a4f915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r950909670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6656,6 +6656,10 @@ with pkgs;
>  
>    hwinfo = callPackage ../tools/system/hwinfo { };
>  
> +  hw-probe = perlPackages.callPackage ../tools/system/hw-probe {
> +    vulkan-utils = haskell.lib.compose.justStaticExecutables haskellPackages.vulkan-utils;

We should add a top-level entry for this.
