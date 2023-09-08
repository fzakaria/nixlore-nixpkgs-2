From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiomqtt: 1.1.0 -> 1.2.0
Date: Fri, 08 Sep 2023 22:43:17 +0000
Message-ID: <254101.rc1320397305@nixpkgs.nixlore.dev>
In-Reply-To: <254101.patch.dbdf22e7b319@nixpkgs.nixlore.dev>
References: <254101@nixpkgs.nixlore.dev> <254101.patch.dbdf22e7b319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254101#discussion_r1320397305
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiomqtt/default.nix b/pkgs/development/python-modules/aiomqtt/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiomqtt";
> -  version = "1.1.0";
> +  version = "1.2.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
From changelog:
> Drop support for Python 3.7
