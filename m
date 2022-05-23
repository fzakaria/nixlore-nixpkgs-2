From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Mon, 23 May 2022 06:47:54 +0000
Message-ID: <173671.rc879077186@nixpkgs.nixlore.dev>
In-Reply-To: <173671.rc878127070@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.rc878127070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r879077186
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
>    pname = "awless";

ZHF means the packages that are broken come into view. When looking at the derivation and the upstream project you review if its just better to drop it as unmaintained rather than mark it broken

#172281

If you as the maintainer want to keep it then fair enough. I dont think there's an explicit nixpkgs policy around dead projects
