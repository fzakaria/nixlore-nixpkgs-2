From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sexp: init at 0.8.6
Date: Wed, 28 Jun 2023 02:13:11 +0000
Message-ID: <239889.rc1244580857@nixpkgs.nixlore.dev>
In-Reply-To: <239889.rc1244023686@nixpkgs.nixlore.dev>
References: <239889@nixpkgs.nixlore.dev> <239889.rc1244023686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239889#discussion_r1244580857
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sexp/default.nix b/pkgs/development/libraries/sexp/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, cmake
> +, fetchFromGitHub
> +, gtest
> +, pkg-config
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {

@drupol  Interesting!  Thanks for the info.  `rec` has been replaced now.
