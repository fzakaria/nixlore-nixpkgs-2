From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.astroid: 2.4.2 -> 2.5.0
Date: Wed, 17 Feb 2021 16:11:04 +0000
Message-ID: <112908.rc577742875@nixpkgs.nixlore.dev>
In-Reply-To: <112908.rc577448045@nixpkgs.nixlore.dev>
References: <112908@nixpkgs.nixlore.dev> <112908.rc577448045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112908#discussion_r577742875
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -1,29 +1,39 @@
> [...]
> -
>    # From astroid/__pkginfo__.py
> -  propagatedBuildInputs = [ lazy-object-proxy six wrapt ]
> -    ++ lib.optional (pythonOlder "3.5") typing
> -    ++ lib.optional (!isPyPy) typed-ast;
> +  propagatedBuildInputs = [
> +    lazy-object-proxy
> +    six

I should stop doing many things in parallel. I clearly loose track of things. :roll_eyes:
