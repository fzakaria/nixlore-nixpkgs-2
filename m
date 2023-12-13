From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PythonPackages.randomgen: init at 1.23.1
Date: Wed, 13 Dec 2023 23:19:16 +0000
Message-ID: <233173.rc1425982872@nixpkgs.nixlore.dev>
In-Reply-To: <233173.patch.dad9acce8a4b@nixpkgs.nixlore.dev>
References: <233173@nixpkgs.nixlore.dev> <233173.patch.dad9acce8a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233173#discussion_r1425982872
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/randomgen/default.nix b/pkgs/development/python-modules/randomgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, setuptools-scm
> +, wheel
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "randomgen";
> +  version = "1.23.1";
> +  format = "pyproject";

Should be `pyproject = true;` now (see https://github.com/NixOS/nixpkgs/commit/39c64e232328e09284c766d2b56f2d680e511d41).
