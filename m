From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyairvisual: drop asynctest
Date: Tue, 14 Feb 2023 01:43:20 +0000
Message-ID: <216198.rc1105202259@nixpkgs.nixlore.dev>
In-Reply-To: <216198.rc1104918466@nixpkgs.nixlore.dev>
References: <216198@nixpkgs.nixlore.dev> <216198.rc1104918466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216198#discussion_r1105202259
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

cc @mweinelt @FRidh @jonringer
