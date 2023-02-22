From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:45:35 +0000
Message-ID: <217585.rc1113943571@nixpkgs.nixlore.dev>
In-Reply-To: <217585.r1308661773@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.r1308661773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113943571
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,58 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, fetchurl
> +, cmake
> +}:
> +
> +let
> +  common = import ./common.nix { inherit lib; };

I suggest inlining `common.nix` right into this file.
