From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.aiohttp:_remove_pytest-xdist_?= =?utf-8?q?again_and_add_a_commen=E2=80=A6?=
Date: Wed, 10 May 2023 15:00:36 +0000
Message-ID: <231076.rc1190043074@nixpkgs.nixlore.dev>
In-Reply-To: <231076.patch.0f8d279ceb0d@nixpkgs.nixlore.dev>
References: <231076@nixpkgs.nixlore.dev> <231076.patch.0f8d279ceb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231076#discussion_r1190043074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -124,7 +123,7 @@ buildPythonPackage rec {
>    '' + lib.optionalString stdenv.isDarwin ''
>      # Work around "OSError: AF_UNIX path too long"
>      export TMPDIR="/tmp"
> -  '';
> +   '';

```suggestion
  '';
```
