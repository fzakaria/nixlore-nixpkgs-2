From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: init at 2021.04.0
Date: Thu, 22 Apr 2021 08:56:07 +0000
Message-ID: <120173.rc618212802@nixpkgs.nixlore.dev>
In-Reply-To: <120173.patch.d595069d0fb5@nixpkgs.nixlore.dev>
References: <120173@nixpkgs.nixlore.dev> <120173.patch.d595069d0fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120173#discussion_r618212802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -1,28 +1,23 @@
> [...]
> -, fetchFromGitHub
> -, pythonOlder
> -, pytestCheckHook
> -, numpy
> -, stdenv
> -}:
> +{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytestCheckHook, numpy
> +, stdenv, aiohttp, pytest-vcr, requests }:

Please revert this change to keep the diff smaller.
