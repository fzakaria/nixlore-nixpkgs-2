From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sat, 04 Dec 2021 03:06:14 +0000
Message-ID: <142698.rc762377334@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.7ed4633ca3ae@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.7ed4633ca3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762377334
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygetwindow/default.nix b/pkgs/development/python-modules/pygetwindow/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, pyrect
> +}:
> +buildPythonPackage rec {
> +  pname = "PyGetWindow";
> +  version = "0.0.9";
> +  # format = "pyproject";

Remove.
