From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: clarify allowance of using toosl to autogenerate packages
Date: Sun, 16 Jul 2023 20:18:01 +0000
Message-ID: <243848.rc1264741857@nixpkgs.nixlore.dev>
In-Reply-To: <243848.patch.0a47d548015e@nixpkgs.nixlore.dev>
References: <243848@nixpkgs.nixlore.dev> <243848.patch.0a47d548015e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243848#discussion_r1264741857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1514,11 +1514,9 @@ Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is in
> [...]
>  ### Tools {#tools}
>  
> -Packages inside nixpkgs are written by hand. However many tools exist in
> -community to help save time. No tool is preferred at the moment.
> -
> -- [nixpkgs-pytools](https://github.com/nix-community/nixpkgs-pytools)
> -- [poetry2nix](https://github.com/nix-community/poetry2nix)
> +Packages inside nixpkgs must use the `buildPythonPackage` or `buildPythonApplication` function.

```suggestion
Packages inside nixpkgs must use the `buildPythonPackage` or `buildPythonApplication` function
, because we can only provide security support for non-vendored dependencies.
```
