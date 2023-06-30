From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysubs2: init at 1.6.1
Date: Fri, 30 Jun 2023 01:49:21 +0000
Message-ID: <238877.rc1247322222@nixpkgs.nixlore.dev>
In-Reply-To: <238877.rc1246620221@nixpkgs.nixlore.dev>
References: <238877@nixpkgs.nixlore.dev> <238877.rc1246620221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238877#discussion_r1247322222
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysubs2/default.nix b/pkgs/development/python-modules/pysubs2/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysubs2";
> +  version = "1.6.1";
> +  format = "pyproject";
> +
> +  # pypi is missing the 'tests/data' directory, needed to run tests

I removed this, although I'm a bit confused why. I don't care strongly about it though.
