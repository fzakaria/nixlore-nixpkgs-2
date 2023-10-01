From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlnet: ocamlrpcgen executable broken
Date: Sun, 01 Oct 2023 09:28:41 +0000
Message-ID: <258365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258365
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ocamlrpcgen built wrongly, and could not be run

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ nix-build -A pkgs.ocamlPackages.ocamlnet
this path will be fetched (12.89 MiB download, 65.33 MiB unpacked):
  /nix/store/3m1sd1s2xj8rsklhzbxk9zybn7gf7y82-ocaml4.14.1-ocamlnet-4.1.9
copying path '/nix/store/3m1sd1s2xj8rsklhzbxk9zybn7gf7y82-ocaml4.14.1-ocamlnet-4.1.9' from 'https://cache.nixos.org'...
/nix/store/3m1sd1s2xj8rsklhzbxk9zybn7gf7y82-ocaml4.14.1-ocamlnet-4.1.9
$ ./result/bin/ocamlrpcgen 
no bytecode file specified
$ ./result/bin/ocamlrpcgen -help
Usage: ocamlrun [<options>] [--] <executable> [<command-line>]
```
### Expected behavior
Expected help message from ocamlrpcgen,  not from ocamlrun interpreter.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@maggesi

### Metadata
Checked on nixpkgs master commit  639e7964231defbcef0b447d3f6062ff323e21d4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258365
