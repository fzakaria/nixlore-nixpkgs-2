From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2.7-filelock: Init version 3.2.1 for Python 2
Date: Mon, 08 Nov 2021 22:33:50 +0000
Message-ID: <145121.rc745145160@nixpkgs.nixlore.dev>
In-Reply-To: <145121.patch.b982294b6f5a@nixpkgs.nixlore.dev>
References: <145121@nixpkgs.nixlore.dev> <145121.patch.b982294b6f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145121#discussion_r745145160
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filelock/3.2.nix b/pkgs/development/python-modules/filelock/3.2.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "filelock";
> +  version = "3.2.0";

Any reason to not build version 3.2.1 instead? https://github.com/tox-dev/py-filelock/releases/tag/3.2.1

Python 2 support was dropped in version 3.3.0: https://github.com/tox-dev/py-filelock/releases/tag/3.3.0
