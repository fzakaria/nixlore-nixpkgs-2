From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 17:52:53 +0000
Message-ID: <105970.rc536831279@nixpkgs.nixlore.dev>
In-Reply-To: <105970.patch.bda94152b81e@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.patch.bda94152b81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536831279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28752,4 +28752,10 @@ in
>    psftools = callPackage ../os-specific/linux/psftools {};
>  
>    lc3tools = callPackage ../development/tools/lc3tools {};
> +
> +  wayfire = callPackage ../applications/window-managers/wayfire {};
> +  wf-shell = callPackage ../applications/window-managers/wayfire/shell.nix {};

Please put those under window manager/libs and sort them alphabetically.
