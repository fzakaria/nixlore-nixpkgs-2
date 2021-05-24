From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Mon, 24 May 2021 23:54:42 +0000
Message-ID: <124315.rc638361661@nixpkgs.nixlore.dev>
In-Reply-To: <124315@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r638361661
X-GitHub-Login: jtojnar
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

This also sounds like something we should not need.
