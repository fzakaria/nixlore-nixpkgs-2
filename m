From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: python{ => .pythonForBuild}.interpreter
Date: Sun, 26 Feb 2023 21:13:08 +0000
Message-ID: <218500.rc1118153075@nixpkgs.nixlore.dev>
In-Reply-To: <218500.patch.2bfa93e01c15@nixpkgs.nixlore.dev>
References: <218500@nixpkgs.nixlore.dev> <218500.patch.2bfa93e01c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218500#discussion_r1118153075
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1019,7 +1019,7 @@ buildPythonPackage rec {
>  
>  The `buildPythonPackage` mainly does four things:
>  
> -* In the `buildPhase`, it calls `${python.interpreter} setup.py bdist_wheel` to
> +* In the `buildPhase`, it calls `${python.pythonForBuild.interpreter} setup.py bdist_wheel` to

:heavy_check_mark: 

https://github.com/NixOS/nixpkgs/blob/05949694d7cd7de5cc606bbcebd9838af6ac72a4/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh#L20
https://github.com/NixOS/nixpkgs/blob/05949694d7cd7de5cc606bbcebd9838af6ac72a4/pkgs/development/interpreters/python/hooks/default.nix#L4
