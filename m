From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Wed, 23 Mar 2022 01:36:23 +0000
Message-ID: <165161.rc832762393@nixpkgs.nixlore.dev>
In-Reply-To: <165161.patch.df83570b8e03@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev> <165161.patch.df83570b8e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#discussion_r832762393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25954,8 +25954,6 @@ with pkgs;
>    firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
>      callPackage = newScope {
>        inherit (rustPackages) cargo rustc;
> -      libpng = libpng_apng;
> -      gnused = gnused_422;

~~If we can do the same for thunderbird we can drop gnused_422 entirely.~~

Missed that you already dropped it from thunderbird. I think it should be safe to remove `gnused_422` entirely.
