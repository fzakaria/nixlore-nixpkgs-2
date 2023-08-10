From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-python-api: init at 0.0.3
Date: Thu, 10 Aug 2023 15:08:34 +0000
Message-ID: <244551.rc1290283232@nixpkgs.nixlore.dev>
In-Reply-To: <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
References: <244551@nixpkgs.nixlore.dev> <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244551#discussion_r1290283232
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, requests
> +, buildPythonPackage
> +, fetchPypi
> +, setuptools

```suggestion
, buildPythonPackage
, fetchPypi
, requests
, setuptools
```
Usually, we sort inputs alphabetically.
