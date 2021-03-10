From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Wed, 10 Mar 2021 23:06:05 +0000
Message-ID: <115841.rc591937808@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.5d1475c63afe@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.5d1475c63afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r591937808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/argp-standalone/default.nix b/pkgs/development/libraries/argp-standalone/default.nix
> @@ -1,44 +1,23 @@
> -{ lib, stdenv, fetchurl, fetchpatch }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook }:

```suggestion
{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
```
