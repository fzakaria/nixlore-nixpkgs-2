From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry-core: 1.0.0 -> 1.0.2
Date: Fri, 05 Mar 2021 18:11:36 +0000
Message-ID: <114970.rc588544722@nixpkgs.nixlore.dev>
In-Reply-To: <114970.rc586348055@nixpkgs.nixlore.dev>
References: <114970@nixpkgs.nixlore.dev> <114970.rc586348055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114970#discussion_r588544722
X-GitHub-Login: fabaff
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

The commit message made sense before it was rebased against `staging-next`.
