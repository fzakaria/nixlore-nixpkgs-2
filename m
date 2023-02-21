From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Tue, 21 Feb 2023 14:36:01 +0000
Message-ID: <216991.rc1113150946@nixpkgs.nixlore.dev>
In-Reply-To: <216991.rc1111582475@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.rc1111582475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1113150946
X-GitHub-Login: davidak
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

Same reason as above. It is not supported. And the build failed.
