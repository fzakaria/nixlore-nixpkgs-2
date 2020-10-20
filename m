From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.block-io: fix build
Date: Tue, 20 Oct 2020 20:23:50 +0000
Message-ID: <100768.rc508814920@nixpkgs.nixlore.dev>
In-Reply-To: <100768.rc508215485@nixpkgs.nixlore.dev>
References: <100768@nixpkgs.nixlore.dev> <100768.rc508215485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100768#discussion_r508814920
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchPypi, buildPythonPackage, base58, ecdsa, pycryptodome, requests, six, setuptools }:
> +{ stdenv, fetchPypi, buildPythonPackage, base58, ecdsa, pycryptodome, requests, six, setuptools, isPy27 }:

good catch, will run `nix-linter` from now on
