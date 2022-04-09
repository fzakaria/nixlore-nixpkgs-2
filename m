From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 09 Apr 2022 19:25:55 +0000
Message-ID: <167900.rc846672051@nixpkgs.nixlore.dev>
In-Reply-To: <167900.rc846670105@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev> <167900.rc846670105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#discussion_r846672051
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13963,11 +13963,6 @@ with pkgs;
>      python = python3;
>      mkDerivation = stdenv.mkDerivation;
>    };
> -  octave-jit = callPackage ../development/interpreters/octave {

I think the alias is still nice. It will at least document that we tried to have the JIT at some point.
