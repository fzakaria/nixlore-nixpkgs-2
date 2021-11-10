From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyairvisual: 5.0.9 -> 2021.10.0
Date: Wed, 10 Nov 2021 14:06:06 +0000
Message-ID: <145342.rc746619164@nixpkgs.nixlore.dev>
In-Reply-To: <145342.patch.0cf19745a641@nixpkgs.nixlore.dev>
References: <145342@nixpkgs.nixlore.dev> <145342.patch.0cf19745a641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145342#discussion_r746619164
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
> @@ -15,19 +15,21 @@
> [...]
>  buildPythonPackage rec {
>    pname = "pyairvisual";
> -  version = "5.0.9";
> +  version = "2021.10.0";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.6";
> +  disabled = pythonOlder "3.7";

Not in the changelog, but: https://github.com/bachya/pyairvisual/blob/dev/pyproject.toml#L43
