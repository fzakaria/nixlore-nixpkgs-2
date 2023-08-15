From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 15:24:30 +0000
Message-ID: <249297.rc1294772161@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294772161
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +, polygon3
> +}:
> +
> +let
> +
> +in buildPythonPackage rec {
> +  pname = "paddleocr";
> +  version = "2.7.0.0";

```suggestion
  version = "2.7.0.0";
  format = "setuptools";
```
