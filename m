From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.regenmaschine: drop asynctest
Date: Mon, 13 Feb 2023 17:51:36 +0000
Message-ID: <216193.rc1104834456@nixpkgs.nixlore.dev>
In-Reply-To: <216193.patch.ae48350154bc@nixpkgs.nixlore.dev>
References: <216193@nixpkgs.nixlore.dev> <216193.patch.ae48350154bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216193#discussion_r1104834456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regenmaschine/default.nix b/pkgs/development/python-modules/regenmaschine/default.nix
> @@ -37,12 +36,14 @@ buildPythonPackage rec {
>    ];
>  
>    nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [

Why not
```suggestion
  nativeCheckInputs = [
```
?
