From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Thu, 10 Aug 2023 15:56:21 +0000
Message-ID: <244532.rc1290352868@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.9a4c9773cf3c@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.9a4c9773cf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1290352868
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  scipy,
> +  scs,
> +  quadprog,
> +}:
> +buildPythonPackage rec {
> +  pname = "qpsolvers";
> +  version = "3.4.0";
> +  format = "pyproject";

```suggestion
  format = "flit";
```
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
