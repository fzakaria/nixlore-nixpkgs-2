From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 09 Apr 2022 19:03:51 +0000
Message-ID: <167900.rc846670105@nixpkgs.nixlore.dev>
In-Reply-To: <167900.patch.88e6baf83235@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev> <167900.patch.88e6baf83235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#discussion_r846670105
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

Please add an alias in `pkgs/top-level/aliases.nix` throwing an error.
