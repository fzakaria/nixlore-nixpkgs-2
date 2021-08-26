From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.isort:_5.6.4_=E2=86=92_5.9.3?=
Date: Thu, 26 Aug 2021 21:26:44 +0000
Message-ID: <132498.rc696989347@nixpkgs.nixlore.dev>
In-Reply-To: <132498.patch.0c0e01fae720@nixpkgs.nixlore.dev>
References: <132498@nixpkgs.nixlore.dev> <132498.patch.0c0e01fae720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132498#discussion_r696989347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
> @@ -27,6 +27,7 @@ in buildPythonPackage rec {
>      colorama
>      hypothesis
>      pylama
> +    pytest-benchmark

We don't want to run benchmarks in the test phase because they are usually very slow and take a lot of time which is unecessary for packaging.
