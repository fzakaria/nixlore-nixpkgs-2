From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 13:46:52 +0000
Message-ID: <127880.rc657118433@nixpkgs.nixlore.dev>
In-Reply-To: <127880.rc657112458@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev> <127880.rc657112458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#discussion_r657118433
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,41 @@
> +{ buildPythonPackage, lib, fetchFromGitHub, libcint, libxc, xcfun, blas,
> +  numpy, scipy, h5py, python3
> +} :
> +
> +buildPythonPackage rec {
> +  pname = "pyscf";
> +  version = "1.7.6.post1";

This is not exactly 1.7.6 but actually the post release as labeled on PyPi. To be consistent I think it might be better to keep the version that is also on PyPi?
