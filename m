From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 23:14:42 +0000
Message-ID: <98598.rc495629665@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495623210@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495623210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495629665
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,115 @@
> -{ stdenv, fetchFromGitHub, llvm, makeWrapper, pcre2, coreutils, which, libressl, libxml2,
> -  cc ? stdenv.cc, lto ? !stdenv.isDarwin }:
> +{ clangStdenv, fetchFromGitHub, fetchurl, llvm, makeWrapper, pcre2, coreutils, which, libressl, libxml2, cmake, z3, substituteAll,

I can do that, I just need to ensure that I leave a comment in both locations with the appropriate reference.
