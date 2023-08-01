From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.liquidctl: 1.12.1 -> 1.13.0
Date: Tue, 01 Aug 2023 01:15:00 +0000
Message-ID: <246334.rc1280019198@nixpkgs.nixlore.dev>
In-Reply-To: <246334.patch.1dab0a05987f@nixpkgs.nixlore.dev>
References: <246334@nixpkgs.nixlore.dev> <246334.patch.1dab0a05987f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246334#discussion_r1280019198
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "liquidctl";
> -  version = "1.12.1";
> +  version = "1.13.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
