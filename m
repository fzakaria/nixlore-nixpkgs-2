From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 1.1.0 -> 1.2.2
Date: Thu, 09 Jul 2020 16:22:54 +0000
Message-ID: <92649.rc452338941@nixpkgs.nixlore.dev>
In-Reply-To: <92649.rc452203605@nixpkgs.nixlore.dev>
References: <92649@nixpkgs.nixlore.dev> <92649.rc452203605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92649#discussion_r452338941
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
> @@ -1,22 +1,23 @@
> [...]
> +, lxml
>  , pytest
>  }:
>  
>  buildPythonPackage rec {
> -  version = "1.1.0";
> +  version = "1.2.2";
>    pname = "xmlschema";

we will never have a python3 < 3.5 in nixpkgs. I think this is okay for now. But your suggestion is technically more correct
