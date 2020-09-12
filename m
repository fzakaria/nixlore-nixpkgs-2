From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic support for the ESP32
Date: Sat, 12 Sep 2020 13:51:23 +0000
Message-ID: <96131.rc487411904@nixpkgs.nixlore.dev>
In-Reply-To: <96131.rc475755953@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev> <96131.rc475755953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131#discussion_r487411904
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
> +{ stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs

@lheckemann I think it's fine. See the very similar changes for VC4 and Redox for GCC 6. If we could break up the GCC derivation like we do with the LLVM family of projects, we could do better, but we haven't done that yet so I think GCC is just kinda doomed to be messier.
