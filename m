From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.minichain: init at 0.3.3
Date: Sat, 12 Aug 2023 12:49:33 +0000
Message-ID: <248195.rc1292278643@nixpkgs.nixlore.dev>
In-Reply-To: <248195.patch.9d13a1dc9869@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev> <248195.patch.9d13a1dc9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195#discussion_r1292278643
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minichain/default.nix b/pkgs/development/python-modules/minichain/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, openai
> +, pytestCheckHook
> +, pythonRelaxDepsHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "minichain";
> +  version = "0.3.3";

```suggestion
  version = "0.3.3";
  format = "setuptools";
```
It seems to be preferable to set `format = "setuptools";` explicitly these days.
