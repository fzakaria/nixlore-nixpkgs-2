From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: 2.7.1 -> 2.8.0
Date: Sun, 25 Jul 2021 13:34:40 +0000
Message-ID: <131423.c886203056@nixpkgs.nixlore.dev>
In-Reply-To: <131423@nixpkgs.nixlore.dev>
References: <131423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131423#issuecomment-886203056
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/b8x5hcbwrmyskr66p5ac5pgw8wshcba7-arb-2.19.0.drv' failed with exit code 2; last 10 log lines:
                   from /build/source/acb_modular.h:16,
                   from epsilon_arg.c:12:
  /nix/store/240aawq8nyyss20xh9sj7zcnxscylw4q-flint-2.8.0/include/flint/fmpz.h:648:15: note: previous declaration of 'fmpz_kronecker' was here
    648 | FLINT_DLL int fmpz_kronecker(const fmpz_t a, const fmpz_t n);
        |               ^~~~~~~~~~~~~~
  make[2]: *** [../Makefile.subdirs:60: ../build/acb_modular/epsilon_arg.lo] Error 1
  make[2]: Leaving directory '/build/source/acb_modular'
  make[1]: *** [Makefile:128: libarb.so.2.10.0] Error 2
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:148: library] Error 2
```
