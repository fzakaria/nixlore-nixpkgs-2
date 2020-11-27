From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: update to add support for LUKS2
Date: Fri, 27 Nov 2020 18:12:20 +0000
Message-ID: <100552.rc531722266@nixpkgs.nixlore.dev>
In-Reply-To: <100552.patch.69f59900308a@nixpkgs.nixlore.dev>
References: <100552@nixpkgs.nixlore.dev> <100552.patch.69f59900308a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100552#discussion_r531722266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_mount/default.nix b/pkgs/os-specific/linux/pam_mount/default.nix
> @@ -1,11 +1,12 @@
> -{ stdenv, fetchurl, autoconf, automake, pkgconfig, libtool, pam, libHX, libxml2, pcre, perl, openssl, cryptsetup, utillinux }:
> +{ stdenv, fetchgit, autoconf, automake, pkgconfig, libtool, pam, libHX, libxml2, pcre, perl, openssl, cryptsetup, utillinux }:
>  
>  stdenv.mkDerivation rec {
> -  name = "pam_mount-2.16";
> +  name = "pam_mount-2.16-g40b6f2f";

```suggestion
  pname = "pam_mount";
  version = "2.16-g40b6f2f";
```
