From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.hevm: unbreak
Date: Sun, 29 Nov 2020 00:51:10 +0000
Message-ID: <105298.rc532125125@nixpkgs.nixlore.dev>
In-Reply-To: <105298.r540426631@nixpkgs.nixlore.dev>
References: <105298@nixpkgs.nixlore.dev> <105298.r540426631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105298#discussion_r532125125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libff/default.nix b/pkgs/development/libraries/libff/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, cmake, boost, gmp, openssl, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libff-${version}";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {

```suggestion
  pname = "libff";
  version = "1.0.0";

  src = fetchFromGitHub {
```
