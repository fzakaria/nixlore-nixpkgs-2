From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Tue, 05 Oct 2021 17:19:50 +0000
Message-ID: <140627.rc722452059@nixpkgs.nixlore.dev>
In-Reply-To: <140627.patch.702a6b7e65d6@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.patch.702a6b7e65d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r722452059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +, types-typed-ast
>  }:
> +
>  buildPythonPackage rec {
>    pname = "mypy";
> -  version = "0.812";
> +  version = "0.910";
>    disabled = !isPy3k;

You didn't copy over the pythonOlder.
