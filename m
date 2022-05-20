From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kde/frameworks: 5.93 -> 5.94
Date: Fri, 20 May 2022 13:05:09 +0000
Message-ID: <173266.rc878123307@nixpkgs.nixlore.dev>
In-Reply-To: <173266.rc878084702@nixpkgs.nixlore.dev>
References: <173266@nixpkgs.nixlore.dev> <173266.rc878084702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173266#discussion_r878123307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kapidox.nix b/pkgs/development/libraries/kde-frameworks/kapidox.nix
> @@ -1,9 +1,25 @@
> -{ mkDerivation, lib, extra-cmake-modules, python3 }:
> +{ mkDerivation, python3, qtbase }:
>  
>  mkDerivation {

Add it next to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/kde-frameworks/default.nix#L92-L94 ?
