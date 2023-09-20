From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jaxtyping: 0.2.21 -> 0.2.22
Date: Wed, 20 Sep 2023 21:09:52 +0000
Message-ID: <256361.rc1332189291@nixpkgs.nixlore.dev>
In-Reply-To: <256361.patch.7a93f2fba162@nixpkgs.nixlore.dev>
References: <256361@nixpkgs.nixlore.dev> <256361.patch.7a93f2fba162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256361#discussion_r1332189291
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -16,14 +16,14 @@
>  let
>    self = buildPythonPackage rec {
>      pname = "jaxtyping";
> -    version = "0.2.21";
> -    format = "pyproject";
> +    version = "0.2.22";
> +    pyproject = true;

did the recommended way of doing this change? i was under the impression that `format = "pyproject";` was still the way to go?
