From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wandb: 0.15.5 -> 0.15.9; remove broken tensorflow from nativeCheckInputs
Date: Fri, 08 Sep 2023 03:41:38 +0000
Message-ID: <252976.rc1319319797@nixpkgs.nixlore.dev>
In-Reply-To: <252976.rc1319313271@nixpkgs.nixlore.dev>
References: <252976@nixpkgs.nixlore.dev> <252976.rc1319313271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252976#discussion_r1319319797
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -141,6 +136,10 @@ buildPythonPackage rec {
>  
>    pythonRelaxDeps = [ "protobuf" ];
>  
> +  pytestFlagsArray = [
> +    "tests/pytest_tests"
> +  ];

How about this?
https://github.com/NixOS/nixpkgs/compare/f09e41ef28250fa2ade4cfb0bcf71e173fc6c91d..5f4ded8f19d946061812603f13cee9e18be5fe62
