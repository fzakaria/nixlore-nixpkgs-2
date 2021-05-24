From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Mon, 24 May 2021 23:51:24 +0000
Message-ID: <124315.rc638360628@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc638359562@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc638359562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r638360628
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/draw-on-you-screen/default.nix b/pkgs/desktops/gnome/extensions/draw-on-you-screen/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchgit, gettext, gnome }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "gnome-shell-extension-draw-on-your-screen";
> +  pname = "gnome-shell-extension-draw-on-you-screen";

Yes it very probably is. Nevertheless, this is the "official" name, and thus the name of the automatically packaged extension ¯\_(ツ)_/¯
