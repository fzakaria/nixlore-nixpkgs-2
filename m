From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumpver: init at 2020.1107 + python.pkgs.lexid
Date: Tue, 01 Dec 2020 00:15:40 +0000
Message-ID: <104761.rc532988217@nixpkgs.nixlore.dev>
In-Reply-To: <104761.patch.faf720d424d4@nixpkgs.nixlore.dev>
References: <104761@nixpkgs.nixlore.dev> <104761.patch.faf720d424d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104761#discussion_r532988217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexid/default.nix b/pkgs/development/python-modules/lexid/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, python, pythonOlder, buildPythonPackage, fetchPypi, pytestCheckHook, click }:
> +
> +buildPythonPackage rec {
> +  pname = "lexid";
> +  version = "2020.1005";
> +  disabled = pythonOlder "3.6";
> +
> +

```suggestion

```
