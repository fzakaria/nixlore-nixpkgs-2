From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Tue, 04 Jul 2023 13:33:06 +0000
Message-ID: <241386.rc1252038309@nixpkgs.nixlore.dev>
In-Reply-To: <241386.r1512901113@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev> <241386.r1512901113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1252038309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xontrib-jupyter/default.nix b/pkgs/development/python-modules/xontrib-jupyter/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  poetry-core,
> +  pytest,
> +  xonsh,
> +}:
> +
> +buildPythonPackage rec {
> +  name = "xontrib-jupyter";
> +  version = "0.3.0";

```suggestion
  version = "0.3.0";
  format = "pyproject";
```
