From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyrainbird: 2.1.0 -> 3.0.0
Date: Sat, 15 Jul 2023 22:13:39 +0000
Message-ID: <243719.rc1264577324@nixpkgs.nixlore.dev>
In-Reply-To: <243719.patch.aa804347c4a6@nixpkgs.nixlore.dev>
References: <243719@nixpkgs.nixlore.dev> <243719.patch.aa804347c4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243719#discussion_r1264577324
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyrainbird";
> -  version = "2.1.0";
> +  version = "3.0.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
