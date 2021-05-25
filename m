From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Tue, 25 May 2021 10:16:29 +0000
Message-ID: <124315.rc638653569@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc638361661@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc638361661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r638653569
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/no-title-bar-forked/default.nix b/pkgs/desktops/gnome/extensions/no-title-bar-forked/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, substituteAll, glib, gettext, xorg }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "gnome-shell-extension-no-title-bar";
> +  pname = "gnome-shell-extension-no-title-bar-forked";

So my point is, the manually packaged extensions must somehow match the automatically packaged ones in order for overriding to work.
