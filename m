From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.tests.tkinter: init
Date: Sat, 19 Aug 2023 11:01:25 +0000
Message-ID: <247868.rc1299171957@nixpkgs.nixlore.dev>
In-Reply-To: <247868.rc1299171772@nixpkgs.nixlore.dev>
References: <247868@nixpkgs.nixlore.dev> <247868.rc1299171772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247868#discussion_r1299171957
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests/test_tkinter/default.nix b/pkgs/development/interpreters/python/tests/test_tkinter/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  ]);
> +
> +  pythonScript = writeText "myscript.py" ''
> +    import tkinter
> +    print(tkinter)
> +  '';
> +
> +in runCommand "${interpreter.name}-site-prefix-mypy-test" {} ''

> `mypy` => `tkinter`

Thanks!
