From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 21.12b0 -> 22.1.0
Date: Sun, 13 Feb 2022 20:45:34 +0000
Message-ID: <157800.rc805412782@nixpkgs.nixlore.dev>
In-Reply-To: <157800.patch.29f5475244ef@nixpkgs.nixlore.dev>
References: <157800@nixpkgs.nixlore.dev> <157800.patch.29f5475244ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157800#discussion_r805412782
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -71,7 +74,7 @@ buildPythonPackage rec {
>      typed-ast # required for tests and python2 extra
>      uvloop
>    ] ++ lib.optional (pythonOlder "3.7") dataclasses
> -    ++ lib.optional (pythonOlder "3.8") typing-extensions;
> +  ++ lib.optional (pythonOlder "3.8") typing-extensions;

```suggestion
  ++ lib.optional (pythonOlder "3.10") typing-extensions;
```
https://github.com/psf/black/pull/2772
