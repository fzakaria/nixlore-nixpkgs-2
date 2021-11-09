From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 17:10:09 +0000
Message-ID: <144253.rc745832412@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc745786555@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc745786555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745832412
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
> @@ -0,0 +1,36 @@
> +{ buildPythonPackage, lib, cmake, cppe, eigen
> +, python, pybind11, numpy, h5py, numba, scipy
> +, pandas, polarizationsolver, pytestCheckHook
> +}:

Ran nixpkgs-fmt on all and sorted
