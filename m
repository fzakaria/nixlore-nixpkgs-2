From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jug: fix tests
Date: Tue, 08 Sep 2020 23:47:37 +0000
Message-ID: <97482.rc485255580@nixpkgs.nixlore.dev>
In-Reply-To: <97482.patch.218dbd832a4f@nixpkgs.nixlore.dev>
References: <97482@nixpkgs.nixlore.dev> <97482.patch.218dbd832a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97482#discussion_r485255580
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jug/default.nix b/pkgs/development/python-modules/jug/default.nix
> @@ -1,7 +1,8 @@
>  { stdenv, buildPythonPackage, fetchPypi, fetchpatch
>  , nose, numpy
>  , bottle, pyyaml, redis, six
> -, zlib }:
> +, zlib
> +, pytest, pytestCheckHook }:

```suggestion
, pytestCheckHook }:
```
