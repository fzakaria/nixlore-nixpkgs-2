From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Mon, 13 Feb 2023 03:43:10 +0000
Message-ID: <215614.rc1103965659@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1103667581@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1103667581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103965659
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, ipython
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "execnb";
> +  version = "0.1.4";
> +  disabled = pythonOlder "3.6";

`pyproject` is for projects that use `pyproject.toml`, while `setuptools` is for other projects with `setup.py` that can be built with setuptools. (`pyproject` is to be preferred in cases where both are possible.)
