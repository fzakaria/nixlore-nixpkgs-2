From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.embrace: init at 4.0.0
Date: Wed, 04 Aug 2021 15:00:08 +0000
Message-ID: <131425.rc682700255@nixpkgs.nixlore.dev>
In-Reply-To: <131425.patch.a76ce66131b0@nixpkgs.nixlore.dev>
References: <131425@nixpkgs.nixlore.dev> <131425.patch.a76ce66131b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131425#discussion_r682700255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embrace/default.nix b/pkgs/development/python-modules/embrace/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  sqlparse, wrapt, pytestCheckHook }:
> +
> +buildPythonPackage rec {
> +  pname = "embrace";
> +  version = "4.0.0";
> +
> +  # the pypi dist does not include the unit tests, so we use the upstream
> +  # sources instead

```suggestion
```
