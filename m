From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 09 Apr 2022 19:12:30 +0000
Message-ID: <167900.rc846670946@nixpkgs.nixlore.dev>
In-Reply-To: <167900.rc846670105@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev> <167900.rc846670105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#discussion_r846670946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13963,11 +13963,6 @@ with pkgs;
>      python = python3;
>      mkDerivation = stdenv.mkDerivation;
>    };
> -  octave-jit = callPackage ../development/interpreters/octave {

> Please add an alias in `pkgs/top-level/aliases.nix` throwing an error.

I was thinking about it, but in this case, `octave-jit` was marked as broken ever since it was introduced so I don't think it's ought an alias since there is no chance anyone ever used this derivation.
