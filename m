From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.0.0 -> 2.1.1
Date: Sat, 20 Mar 2021 23:43:48 +0000
Message-ID: <116952.rc598192721@nixpkgs.nixlore.dev>
In-Reply-To: <116952.patch.1a5ccd133975@nixpkgs.nixlore.dev>
References: <116952@nixpkgs.nixlore.dev> <116952.patch.1a5ccd133975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116952#discussion_r598192721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib3mf/default.nix b/pkgs/development/libraries/lib3mf/default.nix
> @@ -1,26 +1,41 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, ninja, libuuid, libossp_uuid, gtest }:
> +{ lib, stdenv, fetchFromGitHub, cmake, ninja, automaticcomponenttoolkit,
> +  pkg-config, libzip, gtest, openssl, libuuid, libossp_uuid }:

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, ninja, automaticcomponenttoolkit
, pkg-config, libzip, gtest, openssl, libuuid, libossp_uuid }:
```
