From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.lxml-stubs: init at 0.4.0
Date: Fri, 20 Oct 2023 05:29:43 +0000
Message-ID: <260772.rc1366488414@nixpkgs.nixlore.dev>
In-Reply-To: <260772.patch.730aecd9964d@nixpkgs.nixlore.dev>
References: <260772@nixpkgs.nixlore.dev> <260772.patch.730aecd9964d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260772#discussion_r1366488414
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml-stubs/default.nix b/pkgs/development/python-modules/lxml-stubs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pytest-mypy-plugins
> +, lxml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lxml-stubs";
> +  version = "0.4.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
We have a new parameter for pyproject.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
