From: "Creator54" <Creator54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 19:53:41 +0000
Message-ID: <139542.rc716252671@nixpkgs.nixlore.dev>
In-Reply-To: <139542.rc716234705@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev> <139542.rc716234705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#discussion_r716252671
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonApplication, fetchPypi, pkgs }:
> +
> +buildPythonApplication rec {

couldn't build with `buildPythonModule` 
```
error: anonymous function at /home/creator54/nixpkgs/pkgs/development/python-modules/pydeck/default.nix:1:1 called without required argument 'buildPythonModule', at /home/creator54/nixpkgs/lib/customisation.nix:69:16
(use '--show-trace' to show detailed location information)
```

did `buildPythonPackage` as other modules are also using same
also found [this](https://github.com/NixOS/nixpkgs/issues/1466#issuecomment-31698713) .
