From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysideShiboken: fix build
Date: Fri, 23 Oct 2020 00:20:50 +0000
Message-ID: <101121.rc510530134@nixpkgs.nixlore.dev>
In-Reply-To: <101121.patch.f753ebc42c52@nixpkgs.nixlore.dev>
References: <101121@nixpkgs.nixlore.dev> <101121.patch.f753ebc42c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101121#discussion_r510530134
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/shiboken.nix b/pkgs/development/python-modules/pyside/shiboken.nix
> @@ -1,22 +1,39 @@
> [...]
> +, pysideGeneratorrunner
> +, python
> +, qt4
> +, sphinx
> +}:
>  
>  # This derivation provides a Python module and should therefore be called via `python-packages.nix`.
>  # Python 3.5 is not supported: https://github.com/PySide/Shiboken/issues/77

This line and other references to python 3.5 can probably go.
