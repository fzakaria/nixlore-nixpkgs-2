From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imread: 0.7.0 -> 0.7.4, python3Packages.mahotas: 1.4.10 -> 1.4.11
Date: Mon, 31 May 2021 09:52:56 +0000
Message-ID: <124362.rc642367237@nixpkgs.nixlore.dev>
In-Reply-To: <124362.patch.9c0581a47afc@nixpkgs.nixlore.dev>
References: <124362@nixpkgs.nixlore.dev> <124362.patch.9c0581a47afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124362#discussion_r642367237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
> @@ -1,24 +1,30 @@
> -{ buildPythonPackage, fetchFromGitHub, nose, pillow, scipy, numpy, imread, lib, stdenv }:
> +{ buildPythonPackage, fetchFromGitHub, pillow, scipy, numpy, pytest, imread, freeimage, lib, stdenv }:

```suggestion
{ buildPythonPackage, fetchFromGitHub, pillow, scipy, numpy, pytestCheckHook, imread, freeimage, lib, stdenv }:
```
