From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2020-03-09 -> 2024-05-13
Date: Sat, 24 Feb 2024 14:17:34 +0000
Message-ID: <221306.rc1501558049@nixpkgs.nixlore.dev>
In-Reply-To: <221306.rc1225673750@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev> <221306.rc1225673750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306#discussion_r1501558049
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/default.nix b/pkgs/development/tools/build-managers/gn/default.nix
> @@ -2,9 +2,9 @@
> [...]
>  callPackage ./generic.nix args {
>    # Note: Please use the recommended version for Chromium, e.g.:
> -  # https://git.archlinux.org/svntogit/packages.git/tree/trunk/chromium-gn-version.sh?h=packages/gn
> -  rev = "fd3d768bcfd44a8d9639fe278581bd9851d0ce3a";
> -  revNum = "1718"; # git describe HEAD --match initial-commit | cut -d- -f3
> -  version = "2020-03-09";
> -  sha256 = "1asc14y8by7qcn10vbk467hvx93s30pif8r0brissl0sihsaqazr";
> +  # https://github.com/archlinux/svntogit-packages/blob/packages/gn/trunk/chromium-gn-version.sh

The (OmahaProxy)[https://omahaproxy.appspot.com] service which was used by that script is now permanently offline and Arch simply dropped the script for good. Instead I am referring to the chromium nix file, which contains the gn version/rev as well.
