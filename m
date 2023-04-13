From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dssp: 4.0.5 -> 4.2.2.1
Date: Thu, 13 Apr 2023 22:32:44 +0000
Message-ID: <221957.rc1166088863@nixpkgs.nixlore.dev>
In-Reply-To: <221957.patch.28bc96eeca8a@nixpkgs.nixlore.dev>
References: <221957@nixpkgs.nixlore.dev> <221957.patch.28bc96eeca8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221957#discussion_r1166088863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmcfp/default.nix b/pkgs/development/libraries/libmcfp/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, }:
> +stdenv.mkDerivation rec {

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake }:

stdenv.mkDerivation rec {
```
