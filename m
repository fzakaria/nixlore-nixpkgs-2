From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tatsu: 5.5.0 -> 5.6.0
Date: Mon, 22 Mar 2021 16:16:43 +0000
Message-ID: <117223.rc598870441@nixpkgs.nixlore.dev>
In-Reply-To: <117223.patch.d8646daef12b@nixpkgs.nixlore.dev>
References: <117223@nixpkgs.nixlore.dev> <117223.patch.d8646daef12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117223#discussion_r598870441
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
> @@ -1,31 +1,26 @@
> [...]
> +, colorama, regex
> +, pytestrunner, pytestCheckHook, pytest-mypy
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "TatSu";
> -  version = "5.5.0";
> +  pname = "tatsu";

Out of curiosity: Should one always use lowercase / the module name here? (https://github.com/neogeny/TatSu/blob/aec01f6478a37c69612d09050d7228ca3c7141bd/setup.py#L5 and https://github.com/neogeny/TatSu/blob/aec01f6478a37c69612d09050d7228ca3c7141bd/setup.py#L19)
