From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kde/frameworks: 5.93 -> 5.94
Date: Fri, 20 May 2022 12:23:05 +0000
Message-ID: <173266.rc878087704@nixpkgs.nixlore.dev>
In-Reply-To: <173266.rc878084702@nixpkgs.nixlore.dev>
References: <173266@nixpkgs.nixlore.dev> <173266.rc878084702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173266#discussion_r878087704
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kapidox.nix b/pkgs/development/libraries/kde-frameworks/kapidox.nix
> @@ -1,9 +1,25 @@
> -{ mkDerivation, lib, extra-cmake-modules, python3 }:
> +{ mkDerivation, python3, qtbase }:
>  
>  mkDerivation {

Me too, but not sure how that'd pan out with kde's custom `mkDerivation` (which merges these attributes with `srcs.nix` and versions). Would you have a suggestion on how to integrate `buildPythonApplication` with that?
