From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Mon, 07 Aug 2023 19:55:11 +0000
Message-ID: <206074.rc1286330640@nixpkgs.nixlore.dev>
In-Reply-To: <206074.patch.06c2eb44cb6d@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev> <206074.patch.06c2eb44cb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074#discussion_r1286330640
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postgresql,
> +  glibcLocales,
> +}:
> +buildPythonPackage rec {
> +  pname = "pytest-postgresql";
> +  version = "4.1.1";
> +  format = "pyproject";
> +

```suggestion

  disabled = pythonOlder "3.7"

```
