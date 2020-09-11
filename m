From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.flask-api: remove
Date: Fri, 11 Sep 2020 13:55:05 +0000
Message-ID: <97766.rc487061468@nixpkgs.nixlore.dev>
In-Reply-To: <97766.patch.bd6dbf19713d@nixpkgs.nixlore.dev>
References: <97766@nixpkgs.nixlore.dev> <97766.patch.bd6dbf19713d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97766#discussion_r487061468
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-api/default.nix b/pkgs/development/python-modules/flask-api/default.nix
> @@ -1,9 +1,11 @@
> -{ lib, buildPythonPackage, fetchPypi, flask, markdown }:
> +{ lib, buildPythonPackage, python, fetchPypi, flask, markdown }:

```suggestion
{ lib, buildPythonPackage, pythonOlder, fetchPypi, flask, markdown }:
```
