From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 03:04:38 +0000
Message-ID: <133075.rc684705984@nixpkgs.nixlore.dev>
In-Reply-To: <133075.r724859133@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.r724859133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r684705984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flufl/lock.nix b/pkgs/development/python-modules/flufl/lock.nix
> @@ -1,14 +1,20 @@
> [...]
> -, atpublic, psutil, pytest-cov, sybil
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytestCheckHook
> +, atpublic
> +, psutil
> +, pytest-cov

```suggestion
```
Please patch out the usage of cov. We can't send it anywhere or do anything with it.
