From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.sqlite-utils: 3.30 -> 3.31
Date: Sat, 13 May 2023 02:04:17 +0000
Message-ID: <231414.rc1192900166@nixpkgs.nixlore.dev>
In-Reply-To: <231414.patch.37dc4f571bcf@nixpkgs.nixlore.dev>
References: <231414@nixpkgs.nixlore.dev> <231414.patch.37dc4f571bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231414#discussion_r1192900166
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "sqlite-utils";
> -  version = "3.30";
> +  version = "3.31";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
