From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 09 Apr 2022 20:36:27 +0000
Message-ID: <167900.rc846678361@nixpkgs.nixlore.dev>
In-Reply-To: <167900.rc846670105@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev> <167900.rc846670105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#discussion_r846678361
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

Sorry, it is just not as easy to check the git history than see a comment in the code/alias explaining what is happening.

But ok, if you're fine with it I am not that against it.
