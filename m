From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcelemental: 0.25.1 -> 0.26.0
Date: Fri, 06 Oct 2023 09:19:49 +0000
Message-ID: <259235.rc1348466423@nixpkgs.nixlore.dev>
In-Reply-To: <259235.patch.b68f1972fb05@nixpkgs.nixlore.dev>
References: <259235@nixpkgs.nixlore.dev> <259235.patch.b68f1972fb05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259235#discussion_r1348466423
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
> @@ -6,27 +6,30 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "qcelemental";
> -  version = "0.25.1";
> -  format = "setuptools";
> +  version = "0.26.0";
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
We've recently started using this parameter.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
