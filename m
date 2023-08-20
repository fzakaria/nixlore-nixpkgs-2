From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.furo: 2023.7.26 -> 2023.9.10
Date: Sun, 20 Aug 2023 02:14:38 +0000
Message-ID: <250255.rc1299289218@nixpkgs.nixlore.dev>
In-Reply-To: <250255.patch.be160f8f9a48@nixpkgs.nixlore.dev>
References: <250255@nixpkgs.nixlore.dev> <250255.patch.be160f8f9a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250255#discussion_r1299289218
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "furo";
> -  version = "2023.7.26";
> +  version = "2023.8.19";
>    format = "wheel";
>  
>    disable = pythonOlder "3.7";

```suggestion
  disable = pythonOlder "3.8";
```
https://github.com/pradyunsg/furo/blob/0766bb2d6d0392bf90d4e4ac447ae721fa673ee9/pyproject.toml#L17
