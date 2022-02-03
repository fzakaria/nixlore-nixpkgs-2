From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 21.12b0 -> 22.1.0
Date: Thu, 03 Feb 2022 17:17:44 +0000
Message-ID: <157800.rc798796257@nixpkgs.nixlore.dev>
In-Reply-To: <157800.patch.29f5475244ef@nixpkgs.nixlore.dev>
References: <157800@nixpkgs.nixlore.dev> <157800.patch.29f5475244ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157800#discussion_r798796257
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -1,5 +1,10 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder
> +, setuptools-scm
> +, pytestCheckHook
>  , aiohttp
>  , aiohttp-cors
>  , attrs

```suggestion
```
