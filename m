From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.opower: 0.0.26 -> 0.0.29
Date: Fri, 18 Aug 2023 00:27:45 +0000
Message-ID: <249818.rc1297873088@nixpkgs.nixlore.dev>
In-Reply-To: <249818.patch.cddbba5ab768@nixpkgs.nixlore.dev>
References: <249818@nixpkgs.nixlore.dev> <249818.patch.cddbba5ab768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249818#discussion_r1297873088
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "opower";
> -  version = "0.0.26";
> +  version = "0.0.29";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
