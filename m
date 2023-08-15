From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-playwright: 0.3.3 -> 0.4.2
Date: Tue, 15 Aug 2023 07:14:12 +0000
Message-ID: <249244.rc1294266382@nixpkgs.nixlore.dev>
In-Reply-To: <249244.patch.35e22b28cd8a@nixpkgs.nixlore.dev>
References: <249244@nixpkgs.nixlore.dev> <249244.patch.35e22b28cd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249244#discussion_r1294266382
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-playwright";
> -  version = "0.3.3";
> +  version = "0.4.2";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/microsoft/playwright-pytest/pull/177
