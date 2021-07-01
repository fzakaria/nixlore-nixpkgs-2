From: "jedbrown" <jedbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Thu, 01 Jul 2021 16:06:09 +0000
Message-ID: <128856.rc662419476@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc662415937@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc662415937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662419476
X-GitHub-Login: jedbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +53,35 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> +
>    meta = with lib; {
> -    description = ''
> -      Library of linear algebra algorithms for solving partial differential
> -      equations
> -    '';
> +    description = "Linear algebra algorithms for solving partial differential equations";

or
```suggestion
    description = "Portable Extensible Toolkit for Scientific computation";
```
