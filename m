From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrodigal: init
Date: Sat, 15 Jul 2023 09:49:23 +0000
Message-ID: <243541.rc1264370071@nixpkgs.nixlore.dev>
In-Reply-To: <243541.patch.bb81d55a813b@nixpkgs.nixlore.dev>
References: <243541@nixpkgs.nixlore.dev> <243541.patch.bb81d55a813b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243541#discussion_r1264370071
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrodigal/default.nix b/pkgs/development/python-modules/pyrodigal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, cython
> +, archspec
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyrodigal";
> +  version = "2.2.0";
> +

Can we add:
```
format = "setuptools";
```
to the derivation?
