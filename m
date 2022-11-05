From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 17:42:34 +0000
Message-ID: <199709.rc1014670352@nixpkgs.nixlore.dev>
In-Reply-To: <199709.rc1014655727@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev> <199709.rc1014655727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014670352
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
> @@ -21,11 +21,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gnome-color-manager";
> -  version = "3.32.0";
> +  version = "3.36.0";

Ok, gcm-calibrate is still a dependency of gnome-control-center

https://gitlab.gnome.org/search?search=gcm-calibrate&nav_source=navbar&project_id=660&group_id=8&search_code=true&repository_ref=43.1
