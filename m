From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Fri, 04 Mar 2022 17:35:34 +0000
Message-ID: <161947.rc819775598@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r819775598
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, filelock
> +, pytest
> +, nose
> +, parameterized
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "theano-PyMC";

```suggestion
  pname = "theano-pymc";
```
