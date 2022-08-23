From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.allure-behave,allure-pytest: 2.9.45 -> 2.10.0
Date: Tue, 23 Aug 2022 18:10:14 +0000
Message-ID: <188043.rc952965046@nixpkgs.nixlore.dev>
In-Reply-To: <188043.patch.c70ef83d90c5@nixpkgs.nixlore.dev>
References: <188043@nixpkgs.nixlore.dev> <188043.patch.c70ef83d90c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188043#discussion_r952965046
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-behave/default.nix b/pkgs/development/python-modules/allure-behave/default.nix
> @@ -9,13 +9,13 @@
>  
>  buildPythonPackage rec {
>    pname = "allure-behave";
> -  version = "2.9.45";
> +  version = "2.10.0";
>  
>    disabled = pythonOlder "3.4";

Upstream dropped support for [Python < 3.7](https://github.com/allure-framework/allure-python/releases/tag/2.10.0).
```suggestion
  disabled = pythonOlder "3.7";
```
