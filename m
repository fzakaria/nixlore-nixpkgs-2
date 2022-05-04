From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{nbclient: 0.5.11 -> 0.6.2, nbconvert: 6.4.2 -> 6.5.0, bleach: 4.1.0 -> 5.0.0}
Date: Wed, 04 May 2022 22:36:34 +0000
Message-ID: <168473.rc865438447@nixpkgs.nixlore.dev>
In-Reply-To: <168473.patch.e02a0ba32c1e@nixpkgs.nixlore.dev>
References: <168473@nixpkgs.nixlore.dev> <168473.patch.e02a0ba32c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168473#discussion_r865438447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -5,12 +5,16 @@
>  
>  buildPythonPackage rec {
>    pname = "nbclient";
> -  version = "0.5.13";
> +  version = "0.6.2";
> +  # As of version 0.6.2, there is both a setup.py and pyproject.toml. However,
> +  # the pyproject.toml does not appear to be the main entry point.

```suggestion
```
Useless comment, we don't need that.
