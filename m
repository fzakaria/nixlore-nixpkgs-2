From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.camel-converter: 3.0.0 -> 3.0.1
Date: Tue, 27 Jun 2023 12:40:26 +0000
Message-ID: <240060.rc1243669195@nixpkgs.nixlore.dev>
In-Reply-To: <240060.patch.b297d887669e@nixpkgs.nixlore.dev>
References: <240060@nixpkgs.nixlore.dev> <240060.patch.b297d887669e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240060#discussion_r1243669195
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camel-converter/default.nix b/pkgs/development/python-modules/camel-converter/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "camel-converter";
> -  version = "3.0.0";
> +  version = "3.0.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
