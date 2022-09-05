From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 0.24.4 -> 1.0.5
Date: Mon, 05 Sep 2022 14:17:19 +0000
Message-ID: <187008.rc962953217@nixpkgs.nixlore.dev>
In-Reply-To: <187008.patch.61834938fdcc@nixpkgs.nixlore.dev>
References: <187008@nixpkgs.nixlore.dev> <187008.patch.61834938fdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187008#discussion_r962953217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -1,38 +1,38 @@
> -{ buildPythonPackage, fetchFromGitHub, fetchpatch, lib, pythonOlder
> -, clang_7, python2
> +{ buildPythonPackage, fetchFromGitHub, lib, pythonOlder
> +, clang_12, python2, python3

```suggestion
, clang_12, python2, python
```
