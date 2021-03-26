From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.envisage: 4.9.2 -> 5.0.0
Date: Fri, 26 Mar 2021 19:04:23 +0000
Message-ID: <117719.rc602528437@nixpkgs.nixlore.dev>
In-Reply-To: <117719.rc602519146@nixpkgs.nixlore.dev>
References: <117719@nixpkgs.nixlore.dev> <117719.rc602519146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117719#discussion_r602528437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
> @@ -17,7 +17,6 @@ buildPythonPackage rec {
>      configobj
>      six
>      traitsui
> -  ] ++ lib.optionals (pythonOlder "3.9") [

importlib_resources is the backport of importlib.resources. If importlib.resources fails to import you should try to import the backport importlib_resources.
