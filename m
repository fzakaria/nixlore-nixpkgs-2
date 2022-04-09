From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 09 Apr 2022 20:06:35 +0000
Message-ID: <167900.rc846675845@nixpkgs.nixlore.dev>
In-Reply-To: <167900.rc846670105@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev> <167900.rc846670105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#discussion_r846675845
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

I really don't think so. It is not like this will cost anything, and will still be useful for at least documentation.

But this is all my opinion. If you discord from me feel free to ignore this comment.
