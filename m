From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-git: 20180602 -> 20200303
Date: Sat, 02 Jan 2021 09:03:04 +0000
Message-ID: <108150.rc550861160@nixpkgs.nixlore.dev>
In-Reply-To: <108150.rc550797858@nixpkgs.nixlore.dev>
References: <108150@nixpkgs.nixlore.dev> <108150.rc550797858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108150#discussion_r550861160
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/git.nix b/pkgs/applications/window-managers/dwm/git.nix
> @@ -1,16 +1,18 @@
> -{ stdenv, fetchgit, libX11, libXinerama, libXft, patches ? [], conf ? null }:
> +{ stdenv, fetchgit, libX11, libXinerama, libXft, writeText, patches ? [ ]
> +, conf ? null }:
>  
> -let
> -  name = "dwm-git-20180602";
> -in
> +with stdenv.lib;

Sandro, got it, updated.
