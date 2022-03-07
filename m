From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Mon, 07 Mar 2022 16:44:36 +0000
Message-ID: <163131.rc820894624@nixpkgs.nixlore.dev>
In-Reply-To: <163131.patch.a65471fb258e@nixpkgs.nixlore.dev>
References: <163131@nixpkgs.nixlore.dev> <163131.patch.a65471fb258e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163131#discussion_r820894624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gnome-breeze/default.nix b/pkgs/data/themes/gnome-breeze/default.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchgit }:
>  
>  stdenv.mkDerivation {
> -  name = "gnome-breeze-20160526";
> +  pname = "gnome-breeze";
> +  version = "unstable-2016-05-26";
>    src = fetchgit {
>      url = "https://github.com/dirruk1/gnome-breeze";

Candidate for fetchFromGitHub.
