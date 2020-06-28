From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.webargs: init at 6.1.0
Date: Sun, 28 Jun 2020 05:55:14 +0000
Message-ID: <91703.rc446604660@nixpkgs.nixlore.dev>
In-Reply-To: <91703.patch.bd223b0dbdbe@nixpkgs.nixlore.dev>
References: <91703@nixpkgs.nixlore.dev> <91703.patch.bd223b0dbdbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91703#discussion_r446604660
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webtest-aiohttp/default.nix b/pkgs/development/python-modules/webtest-aiohttp/default.nix
> @@ -0,0 +1,30 @@
> +{ buildPythonPackage, fetchFromGitHub, lib, isPy27, webtest, invoke, flake8
> +, aiohttp, pytest, pytest-aiohttp }:

```suggestion
, aiohttp, pytest, pytest-aiohttp }:

```
