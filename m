From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 1.1.0 -> 1.2.2
Date: Thu, 09 Jul 2020 13:08:18 +0000
Message-ID: <92649.rc452203605@nixpkgs.nixlore.dev>
In-Reply-To: <92649.patch.8ad59a39fe6b@nixpkgs.nixlore.dev>
References: <92649@nixpkgs.nixlore.dev> <92649.patch.8ad59a39fe6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92649#discussion_r452203605
X-GitHub-Login: drewrisinger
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

```suggestion
  disabled = pythonOlder "3.5";

```
