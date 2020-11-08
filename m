From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0 -> 2.1.0
Date: Sun, 08 Nov 2020 03:55:00 +0000
Message-ID: <102671.c723527104@nixpkgs.nixlore.dev>
In-Reply-To: <102671@nixpkgs.nixlore.dev>
References: <102671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102671#issuecomment-723527104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.bap and libbap build fine on master but now something else fails. I think my builder is a bit flakey and not reliable for ocaml.

```
building
build flags: SHELL=/nix/store/7kzamk0abm530kkr5v106hnc3cfscwkc-bash-4.4-p23/bin/bash
ocamlbuild -use-ocamlfind opaline.native
/bin/sh: tput: command not found
+ ocamlfind ocamlopt -linkpkg -package unix,opam-file-format opaline.cmx -o opaline.native
File "_none_", line 1:
Error: No implementations provided for the following modules:
         OpamParser referenced from opaline.cmx
Command exited with code 2.
Compilation unsuccessful after building 4 targets (0 cached) in 00:00:00.
make: *** [Makefile:13: opaline.native] Error 10
```
