From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Sat, 21 Oct 2023 14:43:44 +0000
Message-ID: <259529.rc1367740235@nixpkgs.nixlore.dev>
In-Reply-To: <259529.patch.718846995b86@nixpkgs.nixlore.dev>
References: <259529@nixpkgs.nixlore.dev> <259529.patch.718846995b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259529#discussion_r1367740235
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, fetchPypi, poetry-core
> +, click, cookiecutter, gitpython, importlib-metadata, toml, typer
> +}:
> +
> +buildPythonPackage rec {

Why not `buildPythonApplication`?
