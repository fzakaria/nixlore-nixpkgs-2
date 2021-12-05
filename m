From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sun, 05 Dec 2021 16:17:08 +0000
Message-ID: <146583.rc762583925@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc753699463@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc753699463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r762583925
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchurl, fetchpatch, buildPackages
> +{ stdenv, lib, fetchurl, fetchpatch, buildPackages, pkgs

Is there a problem with `pkgs` in the inputs?  I mean, we commonly pass `buildPackages` and similar, so is this really any different?
