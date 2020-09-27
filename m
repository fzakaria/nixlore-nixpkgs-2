From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 04:06:03 +0000
Message-ID: <98598.rc495525236@nixpkgs.nixlore.dev>
In-Reply-To: <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495525236
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,105 @@
> -{ stdenv, fetchFromGitHub, llvm, makeWrapper, pcre2, coreutils, which, libressl, libxml2,
> -  cc ? stdenv.cc, lto ? !stdenv.isDarwin }:
> +{ clangStdenv, fetchFromGitHub, fetchurl, llvm, makeWrapper, pcre2, coreutils, which, libressl, libxml2, cmake, z3,

Could you explain why do you need clangStdenv?
