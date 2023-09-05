From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bracex: 2.3.post1 -> 2.4
Date: Tue, 05 Sep 2023 08:36:37 +0000
Message-ID: <253298.rc1315568519@nixpkgs.nixlore.dev>
In-Reply-To: <253298.patch.4df3112be15e@nixpkgs.nixlore.dev>
References: <253298@nixpkgs.nixlore.dev> <253298.patch.4df3112be15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253298#discussion_r1315568519
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bracex/default.nix b/pkgs/development/python-modules/bracex/default.nix
> @@ -8,13 +8,13 @@
>  
>  buildPythonPackage rec {
>    pname = "bracex";
> -  version = "2.3.post1";
> +  version = "2.4";
>    format = "pyproject";
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/facelessuser/bracex/blob/9c9e5465f1a6d6e40763c9a2501b47a039909c30/pyproject.toml#L12
