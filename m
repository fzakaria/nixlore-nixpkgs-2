From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.conda-package-handling: init at 2.0.2
Date: Wed, 13 Dec 2023 13:20:25 +0000
Message-ID: <226930.rc1425346535@nixpkgs.nixlore.dev>
In-Reply-To: <226930.patch.27979cba4212@nixpkgs.nixlore.dev>
References: <226930@nixpkgs.nixlore.dev> <226930.patch.27979cba4212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226930#discussion_r1425346535
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-package-handling/default.nix b/pkgs/development/python-modules/conda-package-handling/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +
> +  pname = "conda-package-handling";
> +  version = "2.0.2";
> +
> +  format = "pyproject";

Should be `pyproject = true;` now (see https://github.com/NixOS/nixpkgs/commit/39c64e232328e09284c766d2b56f2d680e511d41).
