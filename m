From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.qtest: 2.11 -> 2.11.1
Date: Thu, 05 Nov 2020 04:01:50 +0000
Message-ID: <102636.c722127227@nixpkgs.nixlore.dev>
In-Reply-To: <102636@nixpkgs.nixlore.dev>
References: <102636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102636#issuecomment-722127227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102636` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- liquidsoap

  9 packages failed to build:

- beluga
- flow
- fstar
- libbap
- python27Packages.bap
- python37Packages.bap
- python38Packages.bap
- satysfi
- stog

edit: manually successful rebuild:
- beluga
- flow contains an ``/bin/sh: tput: not found`` but otherwise builds
- fstar also prints a few ``/bin/sh: tput: not found``
- lwt_react
```
E: Field 'ocaml_version' is not set: Field 'ocamlc_config_map' is not set: Sys_error("'/nix/store/ndrqqrgn5mvgpq83n2wal39z6dl991fr-ocaml-4.07.1/bin/ocamlc.opt' -config > '/build/oasis-2572ba.txt': No such file or directory")
make: *** [Makefile:34: setup.data] Error 1
```
- satysfi
- stog spams ``patchelf: wrong ELF type``
- python38Packages.bap
