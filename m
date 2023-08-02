From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Wed, 02 Aug 2023 20:56:02 +0000
Message-ID: <245670.rc1282411096@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1282023854@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1282023854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1282411096
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, pyupgrade
> +, ruff
> +, tokenize-rt
> +, tomli
> +}:
> +buildPythonPackage rec {
> +  pname = "nbqa";
> +  version = "1.7.0";

[`format ? "setuptools"`](https://github.com/l0b0/nixpkgs/blob/5aeb601daec87e5cefb01b68266282d5072aed34/pkgs/development/interpreters/python/mk-python-derivation.nix#L92-L92), so this isn't necessary.
