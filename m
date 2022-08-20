From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tinycss2: 1.1.0 -> 1.1.1
Date: Sat, 20 Aug 2022 11:24:31 +0000
Message-ID: <187581.rc950684691@nixpkgs.nixlore.dev>
In-Reply-To: <187581.patch.28fa56d1fce8@nixpkgs.nixlore.dev>
References: <187581@nixpkgs.nixlore.dev> <187581.patch.28fa56d1fce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187581#discussion_r950684691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -4,38 +4,41 @@
> [...]
> +, flit-core
>  }:
>  
>  buildPythonPackage rec {
>    pname = "tinycss2";
> -  version = "1.1.0";
> +  version = "1.1.1";
>    disabled = pythonOlder "3.5";

3.5 is no longer [supported](https://github.com/Kozea/tinycss2/blob/v1.1.1/pyproject.toml#L11).

```suggestion
  disabled = pythonOlder "3.6";
```
