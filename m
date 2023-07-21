From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.identify: 2.5.24 -> 2.5.25
Date: Fri, 21 Jul 2023 00:50:41 +0000
Message-ID: <244522.rc1270130378@nixpkgs.nixlore.dev>
In-Reply-To: <244522.patch.fac84fbd5bd0@nixpkgs.nixlore.dev>
References: <244522@nixpkgs.nixlore.dev> <244522.patch.fac84fbd5bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244522#discussion_r1270130378
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "identify";
> -  version = "2.5.24";
> +  version = "2.5.25";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
