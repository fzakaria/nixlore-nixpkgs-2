From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl_lock: fix darwin build
Date: Tue, 18 May 2021 10:51:56 +0000
Message-ID: <122689.rc634265415@nixpkgs.nixlore.dev>
In-Reply-To: <122689.patch.1473a2bf1a54@nixpkgs.nixlore.dev>
References: <122689@nixpkgs.nixlore.dev> <122689.patch.1473a2bf1a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122689#discussion_r634265415
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flufl/lock.nix b/pkgs/development/python-modules/flufl/lock.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildPythonPackage, fetchPypi, pytestCheckHook
> +{ stdenv, lib, buildPythonPackage, fetchPypi, pytestCheckHook

This change is no longer necessary.
