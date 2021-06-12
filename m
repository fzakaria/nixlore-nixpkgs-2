From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-ast: 1.4.1 -> 1.4.3
Date: Sat, 12 Jun 2021 11:37:31 +0000
Message-ID: <126636.rc650382899@nixpkgs.nixlore.dev>
In-Reply-To: <126636.patch.0f6a466b0cfc@nixpkgs.nixlore.dev>
References: <126636@nixpkgs.nixlore.dev> <126636.patch.0f6a466b0cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126636#discussion_r650382899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-ast/default.nix b/pkgs/development/python-modules/typed-ast/default.nix
> @@ -1,20 +1,20 @@
> [...]
> +    sha256 = "16mn9snwik5n2ib65sw2xcaqdm02j8ps21zgjxf8kyy7qnx2mx4w";
>    };
>    # Only works with Python 3.3 and newer;
>    disabled = pythonOlder "3.3";
>    # No tests in archive
>    doCheck = false;
>    meta = {
>      homepage = "https://pypi.python.org/pypi/typed-ast";

```suggestion
    homepage = "https://github.com/python/typed_ast";
```
