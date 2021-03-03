From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry-core: 1.0.0 -> 1.0.2
Date: Wed, 03 Mar 2021 11:43:12 +0000
Message-ID: <114970.rc586348055@nixpkgs.nixlore.dev>
In-Reply-To: <114970.patch.b1d4fe6b8443@nixpkgs.nixlore.dev>
References: <114970@nixpkgs.nixlore.dev> <114970.patch.b1d4fe6b8443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114970#discussion_r586348055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
> @@ -14,13 +24,21 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ build pep517 toml ];
> +  propagatedBuildInputs = [
> +    build
> +    pep517
> +    toml
> +  ];
>  
> -  checkInputs = [ mock breezy git pytestCheckHook ];

The commit message doesn't make sense. It is already using `pytestCheckHook`.
