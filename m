From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 10 Apr 2022 16:57:16 +0000
Message-ID: <167220.rc846813553@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846038443@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846038443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r846813553
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,168 @@
> +{
> +  lib, gcc10Stdenv, fetchFromGitLab, pkgs, writeText

I will change the `pkgs`, that is a good idea to do.
The software can be built using GCC or Clang, I will do some more experiments to this. Is there any specific recommendation you have? I think I've just copied this `gcc10Stdenv` from some other package that compiles a C code.
