From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-redis: fix build and add pyopenssl
Date: Sun, 19 Mar 2023 10:22:35 +0000
Message-ID: <221974.rc1141324926@nixpkgs.nixlore.dev>
In-Reply-To: <221974.patch.018143e394a2@nixpkgs.nixlore.dev>
References: <221974@nixpkgs.nixlore.dev> <221974.patch.018143e394a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221974#discussion_r1141324926
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-pyopenssl/default.nix b/pkgs/development/python-modules/types-pyopenssl/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, cryptography
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "types-pyOpenSSL";

`pname` should be normalized according to PEP-503, see also https://nixos.org/manual/nixpkgs/stable/#contributing

```suggestion
  pname = "types-pyopenssl";
```
