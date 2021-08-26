From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.isort:_5.6.4_=E2=86=92_5.9.3?=
Date: Thu, 26 Aug 2021 21:57:07 +0000
Message-ID: <132498.rc697004573@nixpkgs.nixlore.dev>
In-Reply-To: <132498.rc696989347@nixpkgs.nixlore.dev>
References: <132498@nixpkgs.nixlore.dev> <132498.rc696989347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132498#discussion_r697004573
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
> @@ -27,6 +27,7 @@ in buildPythonPackage rec {
>      colorama
>      hypothesis
>      pylama
> +    pytest-benchmark

Okay, changed to `--ignore=tests/benchmark/`.
