From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-spec: init at unstable-2023-06-04
Date: Sun, 01 Oct 2023 01:51:40 +0000
Message-ID: <258266.rc1342040284@nixpkgs.nixlore.dev>
In-Reply-To: <258266.patch.71affb0d731d@nixpkgs.nixlore.dev>
References: <258266@nixpkgs.nixlore.dev> <258266.patch.71affb0d731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258266#discussion_r1342040284
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-spec/default.nix b/pkgs/development/python-modules/pytest-spec/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pytest-describe
> +, pytest-cov
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-spec";
> +  version = "unstable-2023-06-04";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
We have recently started using this parameter.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
