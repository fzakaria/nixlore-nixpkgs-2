From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 13:11:22 +0000
Message-ID: <170756.rc862354388@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862354388
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -68,28 +72,34 @@ buildPythonPackage rec {
> [...]
> -  ] ++ lib.optionals (pythonOlder "3.8" && lib.versionOlder version "3.0.0") [
> -    importlib-metadata
>    ];
>  
>    checkInputs = [
>      pytestCheckHook
>      click
>      pytest

```suggestion
```
