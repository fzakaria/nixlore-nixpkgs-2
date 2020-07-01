From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Wed, 01 Jul 2020 15:48:05 +0000
Message-ID: <91504.rc448456439@nixpkgs.nixlore.dev>
In-Reply-To: <91504.r440955024@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.r440955024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r448456439
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/evolution-ews/default.nix b/pkgs/desktops/gnome-3/misc/evolution-ews/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, fetchgit, gnome3, cmake, gettext, intltool, pkgconfig, evolution-data-server
> +, sqlite, gtk3, webkitgtk, libgdata, ... }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "evolution-ews";
> +  version = "3.36.3";
> +  
> +  src = fetchgit {

Why not fetch it from GNOME mirrors?

https://github.com/NixOS/nixpkgs/blob/5bb1198cccb1a161e982dce84e18678ccec65529/pkgs/desktops/gnome-3/apps/evolution/default.nix#L49-L51
