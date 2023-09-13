From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pygmt: 0.9.0 -> 0.10.0
Date: Wed, 13 Sep 2023 00:07:36 +0000
Message-ID: <254669.rc1323782025@nixpkgs.nixlore.dev>
In-Reply-To: <254669.patch.92a969fddc47@nixpkgs.nixlore.dev>
References: <254669@nixpkgs.nixlore.dev> <254669.patch.92a969fddc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254669#discussion_r1323782025
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pygmt";
> -  version = "0.9.0";
> +  version = "0.10.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
https://github.com/GenericMappingTools/pygmt/blob/e59b954dd34497a75f5c2386a4419910b44555db/pyproject.toml#L9
