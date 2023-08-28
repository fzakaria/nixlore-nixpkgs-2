From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.prettytable: 3.5.0 -> 3.8.0
Date: Mon, 28 Aug 2023 00:52:42 +0000
Message-ID: <251813.rc1306780083@nixpkgs.nixlore.dev>
In-Reply-To: <251813.patch.c320fe642e4d@nixpkgs.nixlore.dev>
References: <251813@nixpkgs.nixlore.dev> <251813.patch.c320fe642e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251813#discussion_r1306780083
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
> @@ -1,27 +1,26 @@
> [...]
>  buildPythonPackage rec {
>    pname = "prettytable";
> -  version = "3.5.0";
> +  version = "3.8.0";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.";

```suggestion
  disabled = pythonOlder "3.8";
```
