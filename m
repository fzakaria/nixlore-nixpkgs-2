From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich: 3.2.2 -> 3.4.1
Date: Sun, 31 Jan 2021 17:02:11 +0000
Message-ID: <111453.rc567454256@nixpkgs.nixlore.dev>
In-Reply-To: <111453.rc567433513@nixpkgs.nixlore.dev>
References: <111453@nixpkgs.nixlore.dev> <111453.rc567433513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111453#discussion_r567454256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -1,24 +1,50 @@
> -{ lib, stdenv, fetchurl, perl, gfortran
> -,  openssh, hwloc
> +{ stdenv, lib, fetchurl, perl, gfortran
> +,  openssh, hwloc, autoconf, automake, libtool
> +# device options are ch3 or ch4

Assert is quite useful in this scenario because it fails quite early on but fine with me if you think failing in configure is early enough.
