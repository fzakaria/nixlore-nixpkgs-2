From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Thu, 09 Sep 2021 07:52:57 +0000
Message-ID: <136644.rc705079609@nixpkgs.nixlore.dev>
In-Reply-To: <136644.patch.8fa32dafcc31@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev> <136644.patch.8fa32dafcc31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#discussion_r705079609
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
> @@ -1,29 +1,36 @@
> -{ lib, buildPythonPackage, fetchPypi, toml, tomli }:
> +{ lib
> +, buildPythonPackage
> +, callPackage
> +, fetchPypi
> +, packaging
> +, tomli
> +}:

nit: it would be nice to alphabetize
