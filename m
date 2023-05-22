From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.eth-hash: fix the build by not depending on safe-pysha3
Date: Mon, 22 May 2023 11:33:46 +0000
Message-ID: <233264.rc1200389418@nixpkgs.nixlore.dev>
In-Reply-To: <233264.patch.fcfb25c7baca@nixpkgs.nixlore.dev>
References: <233264@nixpkgs.nixlore.dev> <233264.patch.fcfb25c7baca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233264#discussion_r1200389418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -80,7 +80,7 @@ buildPythonPackage rec {
>    pname = "matplotlib";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.9";
> +  disabled = pythonOlder "3.8";

thats correct https://github.com/matplotlib/matplotlib/blob/v3.7.0/setup.py#L296
