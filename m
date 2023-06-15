From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.jsonschema: depend on pkgutil-resolve-name
Date: Thu, 15 Jun 2023 21:58:24 +0000
Message-ID: <237729.rc1231572457@nixpkgs.nixlore.dev>
In-Reply-To: <237729.patch.acf257276d95@nixpkgs.nixlore.dev>
References: <237729@nixpkgs.nixlore.dev> <237729.patch.acf257276d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237729#discussion_r1231572457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkgutil-resolve-name/default.nix b/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    pname = "pkgutil_resolve_name";
> +    inherit version;
> +    hash = "sha256-NX1snmp1VlPP14iTgXwIU682XdUeyX89NYqBk3O70XQ=";
> +  };

```suggestion
  };

  # has no tests
  doCheck = false;
```
