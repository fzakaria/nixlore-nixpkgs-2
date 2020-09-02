From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic support for the ESP32
Date: Wed, 02 Sep 2020 07:14:20 +0000
Message-ID: <96131.rc481818802@nixpkgs.nixlore.dev>
In-Reply-To: <96131.rc475755953@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev> <96131.rc475755953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131#discussion_r481818802
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
> +{ stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs

Sorry for the delay; it is indeed not trivially clear where this should go — maybe @Ericson2314 and/or @matthewbauer can provide some input, being familiar with stdenv/bootstrapping stuff?
