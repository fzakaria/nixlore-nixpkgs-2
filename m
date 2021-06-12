From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-ast: 1.4.1 -> 1.4.3
Date: Sat, 12 Jun 2021 19:59:05 +0000
Message-ID: <126636.rc650430504@nixpkgs.nixlore.dev>
In-Reply-To: <126636.patch.0f6a466b0cfc@nixpkgs.nixlore.dev>
References: <126636@nixpkgs.nixlore.dev> <126636.patch.0f6a466b0cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126636#discussion_r650430504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-ast/default.nix b/pkgs/development/python-modules/typed-ast/default.nix
> @@ -1,20 +1,40 @@
> [...]
> +  '';
> +
>    meta = {
> -    homepage = "https://pypi.python.org/pypi/typed-ast";
> -    description = "a fork of Python 2 and 3 ast modules with type comment support";
> +    homepage = "https://github.com/python/typed_ast";
> +    description = "Python 2 and 3 ast modules with type comment support";
>      license = lib.licenses.asl20;

Maybe you could add yourself as a maintainer.
