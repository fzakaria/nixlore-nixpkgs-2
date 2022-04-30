From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 18:37:46 +0000
Message-ID: <170756.rc862385146@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862385146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -68,65 +71,48 @@ buildPythonPackage rec {
> [...]
> -    importlib-metadata
>    ];
>  
>    checkInputs = [
>      pytestCheckHook
>      click
> -    pytest
> +    pytest-benchmark

Can we easily remove pytest-benchmark?
