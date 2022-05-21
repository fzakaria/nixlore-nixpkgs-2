From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 21 May 2022 15:10:50 +0000
Message-ID: <120479.rc878705984@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.6ab6d7f9f66e@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.6ab6d7f9f66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r878705984
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchPypi
> +, pytestCheckHook
> +, click
> +, setuptools-scm
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {

Could we use `pythonImportsCheck` here?
