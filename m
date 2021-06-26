From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Sat, 26 Jun 2021 16:46:06 +0000
Message-ID: <128145.rc659191303@nixpkgs.nixlore.dev>
In-Reply-To: <128145.r693328086@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.r693328086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r659191303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder
> +, aiohttp, webargs, apispec3, jinja2
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiohttp-apispec";
> +  version = "2.2.1";

```suggestion
  version = "2.2.1";
  disabled = pythonOlder "3.0";
```
