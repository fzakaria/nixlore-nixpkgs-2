From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 14:00:40 +0000
Message-ID: <127880.rc657131529@nixpkgs.nixlore.dev>
In-Reply-To: <127880.rc657112458@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev> <127880.rc657112458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#discussion_r657131529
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

XCFun does not work with 1.7.6. 1.7.6.post1 addresses this and only this. This is basically the release version as on PyPi. https://pypi.org/project/pyscf/1.7.6.post1/
It just does not have a git tag.
