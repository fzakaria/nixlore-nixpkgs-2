From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.sanic: 21.12.1 -> 22.3.2
Date: Thu, 26 May 2022 16:49:25 +0000
Message-ID: <174716.rc882875857@nixpkgs.nixlore.dev>
In-Reply-To: <174716.patch.c95ab3cc25cb@nixpkgs.nixlore.dev>
References: <174716@nixpkgs.nixlore.dev> <174716.patch.c95ab3cc25cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174716#discussion_r882875857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -95,49 +84,27 @@ buildPythonPackage rec {
> [...]
> -  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
> -    # test fail on aarch64
> -    "test_tls_wrong_options"
> -    "test_cookie_expires"
> -    "test_gunicorn_worker"
> -    "test_gunicorn_worker_no_logs"
> -    "test_gunicorn_worker_with_logs"
> +    # OSError: foo

foo?
