From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Thu, 25 Nov 2021 21:37:03 +0000
Message-ID: <146583.rc757134056@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc753699463@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc753699463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r757134056
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchurl, fetchpatch, buildPackages
> +{ stdenv, lib, fetchurl, fetchpatch, buildPackages, pkgs

Is the current test acceptable? Or should I move the test into an individual one of nixosTests?
