From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Thu, 08 Jul 2021 00:32:24 +0000
Message-ID: <129491.rc665789393@nixpkgs.nixlore.dev>
In-Reply-To: <129491.patch.44471cd70130@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.patch.44471cd70130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r665789393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
> @@ -1,24 +1,58 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, unzip, cmake, python }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, unzip
> +, cmake
> +, python ? null

```suggestion
, python
```
can this be python3?
