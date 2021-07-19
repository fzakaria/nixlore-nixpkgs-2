From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Mon, 19 Jul 2021 20:38:43 +0000
Message-ID: <96873.rc672614560@nixpkgs.nixlore.dev>
In-Reply-To: <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r672614560
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, fetchFromGitHub, buildPythonPackage, jsonschema }:
> +{ lib, fetchFromGitHub, buildPythonPackage,
> +  tkinter, xmlschema, docutils, pygments, pyyaml, enum34, enum-compat, pillow, lxml, jsonschema,
> +  python }:

'python' is unused, can be removed.
