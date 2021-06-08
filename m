From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Tue, 08 Jun 2021 16:33:38 +0000
Message-ID: <126214.c856919825@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#issuecomment-856919825
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing in coq-community/coq-nix-toolbox#35 has shown that CompCert 3.7 fails to build. It errors with:

```

OCAMLC   cparser/pre_parser.mli
OCAMLC   cparser/Cflow.mli
File "cparser/pre_parser.mli", line 114, characters 10-56:
Error: Unbound module MenhirLib
make[2]: *** [Makefile.extr:117: cparser/pre_parser.cmi] Error 2
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:162: ccomp] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:138: all] Error 2
builder for '/nix/store/ws3iklq0zgazba0jrf6jw8gmx7ljfik2-coq8.10-compcert-3.7.drv' failed with exit code 2
error: build of '/nix/store/ws3iklq0zgazba0jrf6jw8gmx7ljfik2-coq8.10-compcert-3.7.drv' failed
Error: Process completed with exit code 100.
```
