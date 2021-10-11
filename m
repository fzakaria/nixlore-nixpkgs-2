From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Mon, 11 Oct 2021 09:20:14 +0000
Message-ID: <138849.rc725940820@nixpkgs.nixlore.dev>
In-Reply-To: <138849.patch.d593b41c55f4@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.patch.d593b41c55f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r725940820
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, setuptools-scm
> +, pyyaml
> +, packaging
> +, pytest

This line needs to be replaced as well.
