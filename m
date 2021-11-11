From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.jedi-lanugage-server: init at 0.34.8
Date: Thu, 11 Nov 2021 15:03:23 +0000
Message-ID: <145372.rc747575731@nixpkgs.nixlore.dev>
In-Reply-To: <145372.rc746727894@nixpkgs.nixlore.dev>
References: <145372@nixpkgs.nixlore.dev> <145372.rc746727894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145372#discussion_r747575731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docstring-to-markdown/default.nix b/pkgs/development/python-modules/docstring-to-markdown/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-XVTlSqqWmvnB5nvjvgGDJmg71KKTq2hHB4//QW7ugvA=";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +    pytest-flake8
> +    mypy

@SuperSandro2000 I think I understood now what you meant. I removed the `pytest-cov` and `pytest-flake8` deps by adding a patch.
