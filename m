From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Tue, 16 Aug 2022 09:51:31 +0000
Message-ID: <185838.rc946564958@nixpkgs.nixlore.dev>
In-Reply-To: <185838.r1073818779@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev> <185838.r1073818779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#discussion_r946564958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_cached-property/default.nix b/pkgs/development/python-modules/backports_cached-property/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder
> +, setuptools-scm, wheel
> +, pytestCheckHook, pytest-mock, pytest-sugar
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "backports.cached-property";

```suggestion
  pname = "backports-cached-property";
```
