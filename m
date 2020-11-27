From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix cross
Date: Fri, 27 Nov 2020 01:16:09 +0000
Message-ID: <105103.rc531295667@nixpkgs.nixlore.dev>
In-Reply-To: <105103.patch.f9e945e0c37e@nixpkgs.nixlore.dev>
References: <105103@nixpkgs.nixlore.dev> <105103.patch.f9e945e0c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105103#discussion_r531295667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -42,20 +57,32 @@ in stdenv.mkDerivation rec {
>  
>    depsBuildBuild = [
>      pkgconfig
> +    binutils

This is the diff is anyone is searching for it.
