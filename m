From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich: 3.2.2 -> 3.4.1
Date: Sun, 31 Jan 2021 14:46:43 +0000
Message-ID: <111453.rc567436483@nixpkgs.nixlore.dev>
In-Reply-To: <111453.rc567433474@nixpkgs.nixlore.dev>
References: <111453@nixpkgs.nixlore.dev> <111453.rc567433474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111453#discussion_r567436483
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -1,24 +1,50 @@
> -{ lib, stdenv, fetchurl, perl, gfortran
> -,  openssh, hwloc
> +{ stdenv, lib, fetchurl, perl, gfortran
> +,  openssh, hwloc, autoconf, automake, libtool

fixed
