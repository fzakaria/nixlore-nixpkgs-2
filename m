From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backoff: init at 1.10.0
Date: Sun, 19 Jul 2020 12:23:17 +0000
Message-ID: <93377.rc456902312@nixpkgs.nixlore.dev>
In-Reply-To: <93377.patch.ad539383d4a7@nixpkgs.nixlore.dev>
References: <93377@nixpkgs.nixlore.dev> <93377.patch.ad539383d4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93377#discussion_r456902312
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backoff/default.nix b/pkgs/development/python-modules/backoff/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "backoff";
> +  version = "1.10.0";
> +
> +  src = fetchPypi {

The source on Pypi does not include tests. Perhaps you should switch the source to the GitHub repository.

> Ran 0 tests in 0.000s
