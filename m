From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 01:53:32 +0000
Message-ID: <235798.rc1216047281@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216047281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, cython, mecab, setuptools-scm }:
> +
> +buildPythonPackage rec {
> +  pname = "fugashi";
> +  version = "1.2.1";
> +

```suggestion
format = "setuptools";

disabled = pythonOlder "3.7";

```
