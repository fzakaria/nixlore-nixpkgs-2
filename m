From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 16:20:45 +0000
Message-ID: <199709.rc1014655727@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014655727
X-GitHub-Login: bobby285271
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

gnome-control-center needs 3.32: https://github.com/NixOS/nixpkgs/pull/84734#issuecomment-1081392518
