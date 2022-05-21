From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 21 May 2022 15:08:57 +0000
Message-ID: <120479.rc878705747@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.00bcf6729290@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.00bcf6729290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r878705747
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srt/default.nix b/pkgs/development/python-modules/srt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, hypothesis
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {

Could we use `pythonImportsCheck` here?
