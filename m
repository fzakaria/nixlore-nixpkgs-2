From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Mon, 20 Feb 2023 07:46:29 +0000
Message-ID: <216991.rc1111582475@nixpkgs.nixlore.dev>
In-Reply-To: <216991.patch.7f6825d9447d@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.patch.7f6825d9447d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1111582475
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,41 @@
> [...]
> +, gcc11Stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +}:
> +
> +let
> +  stdenv = gcc11Stdenv;

Same as above, why not use default compiler here? Using non-default compiler will probably break many more things.
