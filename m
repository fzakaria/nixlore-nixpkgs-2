From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Sat, 08 May 2021 20:50:41 +0000
Message-ID: <118444.rc628795063@nixpkgs.nixlore.dev>
In-Reply-To: <118444.patch.ea3137a66b37@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev> <118444.patch.ea3137a66b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#discussion_r628795063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, git, openssl, makeWrapper, buildPythonApplication, pytest, pytestCheckHook, sudo, ps
> +, setuptools, fetchPypi }:
> +# let pmb_test = callPackage ./pmb_test.nix {};
> +let
> +  repo = builtins.fetchGit {
> +    url = "https://gitlab.com/postmarketOS/pmbootstrap.git";
> +    rev = "a9e100ebcc9d328493695f5ad619d8993e65d537";
> +  };

Please use fetchFromGitLab.
