From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 0.21.5 -> 0.21.6
Date: Fri, 08 Sep 2023 01:45:40 +0000
Message-ID: <253611.rc1319263591@nixpkgs.nixlore.dev>
In-Reply-To: <253611.patch.481363f9a896@nixpkgs.nixlore.dev>
References: <253611@nixpkgs.nixlore.dev> <253611.patch.481363f9a896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253611#discussion_r1319263591
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
> @@ -17,15 +17,15 @@
> [...]
>  
>  buildPythonPackage rec {
> -  version = "0.21.5";
> +  version = "0.21.6";
>    pname = "dulwich";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
https://github.com/jelmer/dulwich/blob/daf70786f929e3fd4995ad5d56bd93b437c20e5e/pyproject.toml#L26
