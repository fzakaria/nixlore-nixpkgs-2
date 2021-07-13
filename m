From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nengo: init at 3.1.0
Date: Tue, 13 Jul 2021 18:56:08 +0000
Message-ID: <130014.rc669029745@nixpkgs.nixlore.dev>
In-Reply-To: <130014.patch.04531da0fdb5@nixpkgs.nixlore.dev>
References: <130014@nixpkgs.nixlore.dev> <130014.patch.04531da0fdb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130014#discussion_r669029745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, buildPythonPackage,
> +  numpy,
> +  scipySupport ? false, scipy,
> +  scikitSupport ? false, scikit-learn,

generally it's preferred to have leading `,`'s, to avoid larger diffs
```suggestion
{ lib, fetchFromGitHub, buildPythonPackage
, numpy
, scipySupport ? false, scipy
, scikitSupport ? false, scikit-learn
```
