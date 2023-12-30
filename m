From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sat, 30 Dec 2023 10:37:29 +0000
Message-ID: <203093.rc1438550978@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1438479701@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1438479701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1438550978
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pythonOlder
> +, ordered-set
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylatex";
> +  version = "1.3.4";
> +  format = "setuptools";

Done!
