From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycatch22: init at 0.4.3
Date: Sun, 01 Oct 2023 02:12:05 +0000
Message-ID: <256313.rc1342041857@nixpkgs.nixlore.dev>
In-Reply-To: <256313.patch.5587474b0930@nixpkgs.nixlore.dev>
References: <256313@nixpkgs.nixlore.dev> <256313.patch.5587474b0930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256313#discussion_r1342041857
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycatch22/default.nix b/pkgs/development/python-modules/pycatch22/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, setuptools
> +, pandas
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pycatch22";
> +  version = "0.4.3";
> +  format = "pyproject";

nits:
```suggestion
  pyproject = true;
```
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
