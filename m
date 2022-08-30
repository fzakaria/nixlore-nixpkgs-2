From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.sphinxcontrib-log-cabinet: init at 1.0.1
Date: Tue, 30 Aug 2022 22:07:17 +0000
Message-ID: <172735.rc958969355@nixpkgs.nixlore.dev>
In-Reply-To: <172735.patch.d2823527adaf@nixpkgs.nixlore.dev>
References: <172735@nixpkgs.nixlore.dev> <172735.patch.d2823527adaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172735#discussion_r958969355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix b/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, sphinx }:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-log-cabinet";
> +  version = "1.0.1";

```suggestion
  version = "1.0.1";
  format = "setuptools";
```
