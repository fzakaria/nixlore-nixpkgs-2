From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: 4.0.0 -> 4.0.1
Date: Sun, 08 Nov 2020 07:30:21 +0000
Message-ID: <102573.rc519269941@nixpkgs.nixlore.dev>
In-Reply-To: <102573.rc519266937@nixpkgs.nixlore.dev>
References: <102573@nixpkgs.nixlore.dev> <102573.rc519266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102573#discussion_r519269941
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, icu, catch2, ronn }:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, icu, catch2, ronn, pandoc }:

You're right. It seems to build fine without it. I pushed the change.
