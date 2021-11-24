From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 24 Nov 2021 08:50:04 +0000
Message-ID: <128145.rc755817473@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc746075246@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc746075246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r755817473
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder
> +, aiohttp, webargs, fetchFromGitHub, callPackage, pytest
> +}:
> +
> +let
> +  apispec3 = callPackage ../apispec/3.nix {};
> +  jinja2 = callPackage ../jinja2/2.nix {};
> +in

So basically aiohttp-apispec has to get out of python-modules and be part of tribler. Right?
