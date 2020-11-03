From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-libvirt: 0.6.1.4.2017-11-08-unstable -> 0.6.1.5
Date: Tue, 03 Nov 2020 15:02:19 +0000
Message-ID: <102533.c721182705@nixpkgs.nixlore.dev>
In-Reply-To: <102533@nixpkgs.nixlore.dev>
References: <102533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102533#issuecomment-721182705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102533` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- virt-top

  5 packages built:

- libguestfs
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs
- vagrant
```
unpacking sources
unpacking source archive /nix/store/l665bfrrl0w0wc5vv5kzzlhpd8j8fij2-virt-top
source root is virt-top
patching sources
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: running: /nix/store/r8b9z1s0di4c8qnhwrpcir7p7rm7s4x7-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/r8b9z1s0di4c8qnhwrpcir7p7rm7s4x7-autoconf-2.69/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: Leaving directory `.'
configuring
configure flags: --prefix=/nix/store/jzp3z29b00nnl2xzf8mgw5nc80x1dam4-virt-top-1.0.9
checking for a BSD-compatible install... /nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin/install -c
checking for ocamlc... ocamlc
OCaml version is 4.10.0
OCaml library path is /nix/store/73wmqn80qnyywp3lyhzhianby333p7dz-ocaml-4.10.0/lib/ocaml
checking for ocamlopt... ocamlopt
checking for ocamlc.opt... ocamlc.opt
checking for ocamlopt.opt... ocamlopt.opt
checking for ocaml... ocaml
checking for ocamldep... ocamldep
checking for ocamlmktop... ocamlmktop
checking for ocamlmklib... ocamlmklib
checking for ocamldoc... ocamldoc
checking for ocamlbuild... no
checking for ocamlfind... ocamlfind
checking for OCaml findlib package unix... found
checking for OCaml findlib package extlib... found
checking for OCaml findlib package libvirt... found
checking for OCaml findlib package curses... found
checking for OCaml findlib package gettext... found
checking for OCaml findlib package xml-light... found
checking for OCaml findlib package csv... found
checking for OCaml findlib package calendar... not found
checking for perldoc... no
checking for ocaml-gettext... ocaml-gettext
checking for msgfmt... msgfmt
configure: creating src/opt_gettext.ml
------------------------------------------------------------
Thanks for downloading virt-top 1.0.9
------------------------------------------------------------
configure: creating ./config.status
config.status: creating Makefile
config.status: creating Make.rules
config.status: creating po/Makefile
config.status: creating src/Makefile
config.status: creating src/version.ml
config.status: creating config.h
building
make -C src opt
make[1]: Entering directory '/build/virt-top/src'
rm -f .depend .depend-t
ocamlfind ocamldep -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv  collect.mli csv_output.mli redraw.mli screen.mli stream_output.mli top.mli types.mli utils.mli collect.ml csv_output.ml main.ml opt_calendar.ml opt_csv.ml opt_gettext.ml opt_xml.ml redraw.ml screen.ml stream_output.ml top.ml types.ml utils.ml version.ml | \
  sed 's/ :/:/' | \
  sed 's/ *$//' | \
  sed -e :a -e '/ *\\$/N; s/ *\\\n */ /; ta' | \
          sort > .depend-t
mv .depend-t .depend
ocamlfind ocamlopt -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c version.ml
ocamlfind ocamlopt -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c opt_gettext.ml
ocamlfind ocamlc -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c utils.mli
ocamlfind ocamlopt -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c utils.ml
ocamlfind ocamlc -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c types.mli
ocamlfind ocamlopt -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c types.ml
ocamlfind ocamlc -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c collect.mli
ocamlfind ocamlopt -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c collect.ml
ocamlfind ocamlc -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c screen.mli
ocamlfind ocamlopt -g -warn-error CDEFLMPSUVYZX-3 -ccopt '' -package unix,extlib,curses,str,libvirt -package gettext-stub -package xml-light -package csv -c screen.ml
File "screen.ml", lines 45-52, characters 17-24:
45 | .................function
46 |   | D.InfoNoState -> '?'
47 |   | D.InfoRunning -> 'R'
48 |   | D.InfoBlocked -> 'S'
49 |   | D.InfoPaused -> 'P'
50 |   | D.InfoShutdown -> 'D'
51 |   | D.InfoShutoff -> 'O'
52 |   | D.InfoCrashed -> 'X'
Error (warning 8): this pattern-matching is not exhaustive.
Here is an example of a case that is not matched:
InfoPMSuspended
File "_none_", line 1:
Warning 58: no cmx file was found in path for module Curses, and its interface was not compiled with -opaque
make[1]: *** [../Make.rules:33: screen.cmx] Error 2
make[1]: Leaving directory '/build/virt-top/src'
make: *** [Makefile:28: opt] Error 2
```
