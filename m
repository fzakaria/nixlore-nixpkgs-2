From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.millheater: 0.10.0 -> 0.11.0
Date: Fri, 04 Aug 2023 01:44:59 +0000
Message-ID: <246993.rc1283887875@nixpkgs.nixlore.dev>
In-Reply-To: <246993.patch.f6063283e122@nixpkgs.nixlore.dev>
References: <246993@nixpkgs.nixlore.dev> <246993.patch.f6063283e122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246993#discussion_r1283887875
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/millheater/default.nix b/pkgs/development/python-modules/millheater/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "millheater";
> -  version = "0.10.0";
> +  version = "0.11.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.10";
```

And the dependency on `cryptography` can be dropped.
