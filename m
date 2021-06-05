From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Sat, 05 Jun 2021 19:37:48 +0000
Message-ID: <125404.rc646027939@nixpkgs.nixlore.dev>
In-Reply-To: <125404.patch.ccb70a892af1@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.patch.ccb70a892af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r646027939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, isPy3k, pythonPackages }:
> +
> +buildPythonPackage rec {
> +  pname = "mailsuite";
> +  version = "1.6.1";
> +
> +  disabled = !isPy3k;

```suggestion
```

python 2 packages are extra.
