From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-25
Date: Fri, 07 Jan 2022 18:58:35 +0000
Message-ID: <152145.rc780465231@nixpkgs.nixlore.dev>
In-Reply-To: <152145.patch.0ecd8d85f034@nixpkgs.nixlore.dev>
References: <152145@nixpkgs.nixlore.dev> <152145.patch.0ecd8d85f034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152145#discussion_r780465231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra/default.nix b/pkgs/development/python-modules/hydra/default.nix
> @@ -45,6 +45,15 @@ buildPythonPackage rec {
> [...]
>  
> +  disabledTestPaths = [
> +    "tests/test_hydra.py"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "hydra"
> +>>>>>>> origin/master

Try again. @jonringer
