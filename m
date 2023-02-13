From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyairvisual: drop asynctest
Date: Mon, 13 Feb 2023 19:19:33 +0000
Message-ID: <216198.rc1104918466@nixpkgs.nixlore.dev>
In-Reply-To: <216198.patch.fab5be185cd4@nixpkgs.nixlore.dev>
References: <216198@nixpkgs.nixlore.dev> <216198.patch.fab5be185cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216198#discussion_r1104918466
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
> @@ -38,8 +37,11 @@ buildPythonPackage rec {
>    ];
>  
>    nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
