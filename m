From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dssp: 4.0.5 -> 4.2.2.1
Date: Thu, 13 Apr 2023 22:30:15 +0000
Message-ID: <221957.rc1166087594@nixpkgs.nixlore.dev>
In-Reply-To: <221957.patch.62943901ddf7@nixpkgs.nixlore.dev>
References: <221957@nixpkgs.nixlore.dev> <221957.patch.62943901ddf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221957#discussion_r1166087594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dssp/default.nix b/pkgs/applications/science/biology/dssp/default.nix
> @@ -1,19 +1,31 @@
> -{ lib, stdenv, fetchFromGitHub, boost, cmake, libcifpp, zlib, }:
> +{ lib, stdenv, fetchFromGitHub, cmake, libcifpp, libmcfp, zlib, }:
> +let
> +  libcifpp-508 = libcifpp.overrideAttrs (oldAttrs: {

```suggestion
  libcifpp' = libcifpp.overrideAttrs (oldAttrs: {
```
