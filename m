From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.radon: init at 6.0.1
Date: Sat, 07 Oct 2023 02:27:13 +0000
Message-ID: <257044.rc1349439024@nixpkgs.nixlore.dev>
In-Reply-To: <257044.patch.be2958005a35@nixpkgs.nixlore.dev>
References: <257044@nixpkgs.nixlore.dev> <257044.patch.be2958005a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257044#discussion_r1349439024
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radon/default.nix b/pkgs/development/python-modules/radon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, mando
> +, colorama
> +, pytest-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "radon";
> +  version = "6.0.1";

```suggestion
  version = "6.0.1";
  pyproject = true;
```
