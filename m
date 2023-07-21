From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.msoffcrypto-tool: 5.0.1 -> 5.1.1
Date: Fri, 21 Jul 2023 01:14:58 +0000
Message-ID: <244561.rc1270139163@nixpkgs.nixlore.dev>
In-Reply-To: <244561.patch.cfe43afc0ab7@nixpkgs.nixlore.dev>
References: <244561@nixpkgs.nixlore.dev> <244561.patch.cfe43afc0ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244561#discussion_r1270139163
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msoffcrypto-tool/default.nix b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "msoffcrypto-tool";
> -  version = "5.0.1";
> +  version = "5.1.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
