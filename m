From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocaml-ng.ocamlPackages.dune_3: Doesn't see raw_spacetime
Date: Thu, 01 Jun 2023 10:14:25 +0000
Message-ID: <235362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235362
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://opam.ocaml.org/packages/raw_spacetime/ is not available in package with dune3 

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-repl> :sh ocaml-ng.ocamlPackages_4_06.spacetime_lib

[nix-shell:~/nixpkgs]$ unpackPhase; cd $sourceRoot; dune installed-libraries
unpacking source archive /nix/store/qqrwgfkw55ziv3b43lmcpcraz63gfypd-source
source root is source
bigarray               (version: [distributed with OCaml])
bytes                  (version: [distributed with OCaml])
compiler-libs          (version: [distributed with OCaml])
compiler-libs.bytecomp (version: [distributed with OCaml])
compiler-libs.common   (version: [distributed with OCaml])
compiler-libs.optcomp  (version: [distributed with OCaml])
compiler-libs.toplevel (version: [distributed with OCaml])
dynlink                (version: [distributed with OCaml])
graphics               (version: [distributed with OCaml])
ocamldoc               (version: [distributed with OCaml])
owee                   (version: 0.6)
stdlib                 (version: [distributed with OCaml])
str                    (version: [distributed with OCaml])
threads                (version: [distributed with OCaml])
threads.posix          (version: [distributed with OCaml])
threads.vm             (version: [distributed with OCaml])
unix                   (version: [distributed with OCaml])

```

### Expected behavior
rawspace should be available

### Additional context
Might be linked https://github.com/ocaml/dune/pull/4946

### Notify maintainers

@NixOS/ocaml

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235362
