From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.xarray-einstats: 0.5.1 -> 0.6.0
Date: Wed, 12 Jul 2023 01:29:55 +0000
Message-ID: <242890.rc1260454720@nixpkgs.nixlore.dev>
In-Reply-To: <242890.patch.fb99b39503bf@nixpkgs.nixlore.dev>
References: <242890@nixpkgs.nixlore.dev> <242890.patch.fb99b39503bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242890#discussion_r1260454720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xarray-einstats/default.nix b/pkgs/development/python-modules/xarray-einstats/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "xarray-einstats";
> -  version = "0.5.1";
> +  version = "0.6.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
