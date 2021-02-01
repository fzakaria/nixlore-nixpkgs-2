From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: xdg_utils -> xdg-utils
Date: Mon, 01 Feb 2021 07:50:06 +0000
Message-ID: <111519.rc567618356@nixpkgs.nixlore.dev>
In-Reply-To: <111519.patch.a6ac3eedbd19@nixpkgs.nixlore.dev>
References: <111519@nixpkgs.nixlore.dev> <111519.patch.a6ac3eedbd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111519#discussion_r567618356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25854,7 +25854,7 @@ in
>  
>    xdg-user-dirs = callPackage ../tools/X11/xdg-user-dirs { };
>  
> -  xdg_utils = callPackage ../tools/X11/xdg-utils {
> +  xdg-utils = callPackage ../tools/X11/xdg-utils {

I think we should add an alias in aliases.nix.
