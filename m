From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Thu, 30 Dec 2021 17:28:35 +0000
Message-ID: <152756.rc776812914@nixpkgs.nixlore.dev>
In-Reply-To: <152756.patch.ef6096748dde@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev> <152756.patch.ef6096748dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#discussion_r776812914
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, python3Packages
> +, pkgs
> +, fetchPypi
> +, tkinter
> +, xlib
> +, xvfb-run

Not used.
