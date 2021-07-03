From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.build: 0.3.0 -> 0.5.1
Date: Sat, 03 Jul 2021 13:36:55 +0000
Message-ID: <129044.rc663366378@nixpkgs.nixlore.dev>
In-Reply-To: <129044.patch.d91979fb324c@nixpkgs.nixlore.dev>
References: <129044@nixpkgs.nixlore.dev> <129044.patch.d91979fb324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129044#discussion_r663366378
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
> @@ -42,20 +44,18 @@ buildPythonPackage rec {
> [...]
>      "test_default_pip_is_never_too_old"
> -    "test_build_isolated - StopIteration"
> -    "test_build_raises_build_exception"
> -    "test_build_raises_build_backend_exception"
> -    "test_projectbuilder.py"
> -    "test_projectbuilder.py"
> +    "test_build"
> +    "test_init"

Reason for these failures?
