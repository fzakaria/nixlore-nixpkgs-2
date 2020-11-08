From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: 4.0.0 -> 4.0.1
Date: Sun, 08 Nov 2020 07:15:46 +0000
Message-ID: <102573.rc519266937@nixpkgs.nixlore.dev>
In-Reply-To: <102573.patch.bbf6b239902b@nixpkgs.nixlore.dev>
References: <102573@nixpkgs.nixlore.dev> <102573.patch.bbf6b239902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102573#discussion_r519266937
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, icu, catch2, ronn }:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, icu, catch2, ronn, pandoc }:

If they switched to pandoc, `ronn` is probably not necessary anymore? Their readme also doesn't state ronn as a dependency.
