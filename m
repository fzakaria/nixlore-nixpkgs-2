From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kde/frameworks: 5.93 -> 5.94
Date: Sun, 22 May 2022 11:30:08 +0000
Message-ID: <173266.rc878844803@nixpkgs.nixlore.dev>
In-Reply-To: <173266.rc878084702@nixpkgs.nixlore.dev>
References: <173266@nixpkgs.nixlore.dev> <173266.rc878084702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173266#discussion_r878844803
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kapidox.nix b/pkgs/development/libraries/kde-frameworks/kapidox.nix
> @@ -1,9 +1,25 @@
> -{ mkDerivation, lib, extra-cmake-modules, python3 }:
> +{ mkDerivation, python3, qtbase }:
>  
>  mkDerivation {

Alternately, we could just drop this package. It's never been used in Nixpkgs. I'm not even sure it has ever been buildable before.
