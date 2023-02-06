From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meep: init at 1.25.0
Date: Mon, 06 Feb 2023 15:27:09 +0000
Message-ID: <214924.rc1097537506@nixpkgs.nixlore.dev>
In-Reply-To: <214924.patch.09d1372cb900@nixpkgs.nixlore.dev>
References: <214924@nixpkgs.nixlore.dev> <214924.patch.09d1372cb900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214924#discussion_r1097537506
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/harminv/default.nix b/pkgs/development/libraries/science/chemistry/harminv/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, gfortran
> +, blas
> +, lapack

I think we should have an ILP64 assert here to check for ABI compatibility.
