From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-ast: 1.4.1 -> 1.4.3
Date: Sat, 12 Jun 2021 13:59:04 +0000
Message-ID: <126636.rc650395868@nixpkgs.nixlore.dev>
In-Reply-To: <126636.rc650382899@nixpkgs.nixlore.dev>
References: <126636@nixpkgs.nixlore.dev> <126636.rc650382899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126636#discussion_r650395868
X-GitHub-Login: lukegb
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

Done, thanks.
