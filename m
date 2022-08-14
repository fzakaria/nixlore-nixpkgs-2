From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-maintenance-mode: Fix missing python-fsutil dependency
Date: Sun, 14 Aug 2022 00:04:36 +0000
Message-ID: <186337.rc945210404@nixpkgs.nixlore.dev>
In-Reply-To: <186337.patch.c36152b37999@nixpkgs.nixlore.dev>
References: <186337@nixpkgs.nixlore.dev> <186337.patch.c36152b37999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186337#discussion_r945210404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -1,5 +1,11 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  pytest,
> +  django,
> +  python-fsutil,
> +}:
>  buildPythonPackage rec {

```suggestion
{ lib
, fetchFromGitHub
, buildPythonPackage
, pytest
, django
, python-fsutil
}:

buildPythonPackage rec {
```
