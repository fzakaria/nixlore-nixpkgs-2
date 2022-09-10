From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.vapoursynth: add a withPlugins to extend it
Date: Sat, 10 Sep 2022 18:53:48 +0000
Message-ID: <190660.rc967689898@nixpkgs.nixlore.dev>
In-Reply-To: <190660.rc967689880@nixpkgs.nixlore.dev>
References: <190660@nixpkgs.nixlore.dev> <190660.rc967689880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190660#discussion_r967689898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
> @@ -1,5 +1,4 @@
> -{ vapoursynth, cython, buildPythonPackage, unittestCheckHook }:
> -
> +{ vapoursynth, cython, buildPythonPackage, unittestCheckHook, pythonPackages }:

```suggestion
{ vapoursynth, cython, buildPythonPackage, unittestCheckHook, pythonPackages }:

```
