From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-utils: 3.5.2 -> 3.6.0
Date: Sat, 17 Jun 2023 03:27:03 +0000
Message-ID: <238180.rc1232945722@nixpkgs.nixlore.dev>
In-Reply-To: <238180.patch.5850ef20c32e@nixpkgs.nixlore.dev>
References: <238180@nixpkgs.nixlore.dev> <238180.patch.5850ef20c32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238180#discussion_r1232945722
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
> @@ -7,20 +7,22 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-utils";
> -  version = "3.5.2";
> -  format = "setuptools";
> +  version = "3.6.0";
> +  format = "pyproject";

```suggestion
  format = "setuptools";
```
The upstream `pyproject.toml` does not define `[build-system]`, so the format is still `setuptools`.
