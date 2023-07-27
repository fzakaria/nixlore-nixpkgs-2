From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pypitoken: 6.0.3 -> 7.0.0
Date: Thu, 27 Jul 2023 02:39:48 +0000
Message-ID: <245584.rc1275670341@nixpkgs.nixlore.dev>
In-Reply-To: <245584.patch.d9248a45f094@nixpkgs.nixlore.dev>
References: <245584@nixpkgs.nixlore.dev> <245584.patch.d9248a45f094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245584#discussion_r1275670341
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypitoken/default.nix b/pkgs/development/python-modules/pypitoken/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pypitoken";
> -  version = "6.0.3";
> +  version = "7.0.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
