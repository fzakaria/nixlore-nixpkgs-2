From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyoutbreaksnearme: 2023.08.0 -> 2023.10.0
Date: Wed, 11 Oct 2023 14:10:24 +0000
Message-ID: <260367.rc1355075110@nixpkgs.nixlore.dev>
In-Reply-To: <260367.patch.a03b1591598d@nixpkgs.nixlore.dev>
References: <260367@nixpkgs.nixlore.dev> <260367.patch.a03b1591598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260367#discussion_r1355075110
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyoutbreaksnearme/default.nix b/pkgs/development/python-modules/pyoutbreaksnearme/default.nix
> @@ -2,51 +2,40 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "pyoutbreaksnearme";
> -  version = "2023.08.0";
> +  version = "2023.10.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
