From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ratelim: init at 0.1.6
Date: Sat, 10 Jul 2021 12:57:09 +0000
Message-ID: <129843.rc667336430@nixpkgs.nixlore.dev>
In-Reply-To: <129843.patch.1dbc93ad5431@nixpkgs.nixlore.dev>
References: <129843@nixpkgs.nixlore.dev> <129843.patch.1dbc93ad5431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129843#discussion_r667336430
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratelim/default.nix b/pkgs/development/python-modules/ratelim/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, decorator
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ratelim";
> +  version = "0.1.1";

The upstream repo is already at [0.1.6](https://github.com/themiurgo/ratelim/blob/master/setup.py#L8) and that version was released on [PyPI](https://pypi.org/project/ratelim/0.1.6/).
