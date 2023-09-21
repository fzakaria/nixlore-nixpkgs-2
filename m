From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.chiavdf: 1.0.10 -> 1.0.11
Date: Thu, 21 Sep 2023 13:26:56 +0000
Message-ID: <256476.rc1333056179@nixpkgs.nixlore.dev>
In-Reply-To: <256476.patch.0639e87001c5@nixpkgs.nixlore.dev>
References: <256476@nixpkgs.nixlore.dev> <256476.patch.0639e87001c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256476#discussion_r1333056179
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chiavdf/default.nix b/pkgs/development/python-modules/chiavdf/default.nix
> @@ -14,12 +14,12 @@
>  
>  buildPythonPackage rec {
>    pname = "chiavdf";
> -  version = "1.0.10";
> +  version = "1.0.11";
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
