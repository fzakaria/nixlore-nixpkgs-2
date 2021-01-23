From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Sat, 23 Jan 2021 12:23:45 +0000
Message-ID: <110553.rc563146586@nixpkgs.nixlore.dev>
In-Reply-To: <110553.patch.627314541dee@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev> <110553.patch.627314541dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553#discussion_r563146586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, docutils }:
> +
> +buildPythonPackage rec {
> +  pname = "rstcheck";
> +  version = "3.3.1";
> +

```suggestion

  disabled = isPy27;

```

and add isPy27 to inputs.
