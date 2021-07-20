From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Tue, 20 Jul 2021 12:26:21 +0000
Message-ID: <96873.rc673074474@nixpkgs.nixlore.dev>
In-Reply-To: <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r673074474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, fetchFromGitHub, buildPythonPackage, jsonschema }:
> +{ lib, fetchFromGitHub, buildPythonPackage,
> +  tkinter, xmlschema, docutils, pygments, pyyaml, enum34, enum-compat, pillow, lxml, jsonschema,
> +  python }:

```suggestion
{ lib, fetchFromGitHub, buildPythonPackage,
, tkinter, xmlschema, docutils, pygments, pyyaml, enum34, enum-compat, pillow, lxml, jsonschema,
, python }:
```
