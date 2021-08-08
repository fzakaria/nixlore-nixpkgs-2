From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cl-wrapper-script: deprecate phases
Date: Sun, 08 Aug 2021 12:02:00 +0000
Message-ID: <133114.c894787181@nixpkgs.nixlore.dev>
In-Reply-To: <133114@nixpkgs.nixlore.dev>
References: <133114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133114#issuecomment-894787181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133114` at ea1d43b1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clfswm <https://gist.github.com/70902e9e56b88d7e565356b9ac87cb5b>

  2 packages built successfully:

- clpm
- nyxt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133114` at ea1d43b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clfswm <https://gist.github.com/b4121b739a198545cc05f4f3ed2664d5>

  324 packages built successfully:

- clpm
- lispPackages._3bmd
- lispPackages._3bmd-ext-code-blocks
- lispPackages.access
- lispPackages.acclimation
- lispPackages.agutil
- lispPackages.alexandria
- lispPackages.anaphora
- lispPackages.arnesi
- lispPackages.array-utils
- lispPackages.arrows
- lispPackages.asdf-package-system
- lispPackages.asdf-system-connections
- lispPackages.babel
- lispPackages.blackbird
- lispPackages.bordeaux-threads
- lispPackages.buildnode
- lispPackages.buildnode-xhtml
- lispPackages.calispel
- lispPackages.caveman
- lispPackages.cffi
- lispPackages.cffi-grovel
- lispPackages.cffi-toolchain
- lispPackages.cffi-uffi-compat
- lispPackages.chanl
- lispPackages.chipz
- lispPackages.chunga
- lispPackages.circular-streams
- lispPackages.cl-aa
- lispPackages.cl-annot
- lispPackages.cl-anonfun
- lispPackages.cl-ansi-text
- lispPackages.cl-async (lispPackages.cl-async-base ,lispPackages.cl-async-util)
- lispPackages.cl-async-repl
- lispPackages.cl-async-ssl
- lispPackages.cl-base64
- lispPackages.cl-cffi-gtk
- lispPackages.cl-cffi-gtk-cairo
- lispPackages.cl-cffi-gtk-gdk
- lispPackages.cl-cffi-gtk-gdk-pixbuf
- lispPackages.cl-cffi-gtk-gio
- lispPackages.cl-cffi-gtk-glib
- lispPackages.cl-cffi-gtk-gobject
- lispPackages.cl-cffi-gtk-pango
- lispPackages.cl-change-case
- lispPackages.cl-cli
- lispPackages.cl-colors
- lispPackages.cl-colors2
- lispPackages.cl-containers
- lispPackages.cl-cookie
- lispPackages.cl-css
- lispPackages.cl-csv
- lispPackages.cl-custom-hash-table
- lispPackages.cl-dbi
- lispPackages.cl-difflib
- lispPackages.cl-dot
- lispPackages.cl-emb
- lispPackages.cl-environments
- lispPackages.cl-fad
- lispPackages.cl-fuse
- lispPackages.cl-fuse-meta-fs
- lispPackages.cl-gobject-introspection
- lispPackages.cl-hooks
- lispPackages.cl-html-diff
- lispPackages.cl-html-parse
- lispPackages.cl-html5-parser
- lispPackages.cl-interpol
- lispPackages.cl-jpeg
- lispPackages.cl-json
- lispPackages.cl-l10n
- lispPackages.cl-l10n-cldr
- lispPackages.cl-libuv
- lispPackages.cl-locale
- lispPackages.cl-markup
- lispPackages.cl-mysql
- lispPackages.cl-paths
- lispPackages.cl-paths-ttf
- lispPackages.cl-pdf
- lispPackages.cl-postgres (lispPackages.cl-postgres_slash_tests)
- lispPackages.cl-postgres_plus_local-time
- lispPackages.cl-ppcre (lispPackages.cl-ppcre-test)
- lispPackages.cl-ppcre-template
- lispPackages.cl-ppcre-unicode
- lispPackages.cl-prevalence
- lispPackages.cl-project
- lispPackages.cl-protobufs
- lispPackages.cl-qprint
- lispPackages.cl-reexport
- lispPackages.cl-slice
- lispPackages.cl-smtp
- lispPackages.cl-speedy-queue
- lispPackages.cl-store
- lispPackages.cl-syntax
- lispPackages.cl-syntax-annot
- lispPackages.cl-syntax-anonfun
- lispPackages.cl-syntax-markup
- lispPackages.cl-syslog
- lispPackages.cl-test-more
- lispPackages.cl-typesetting
- lispPackages.cl-unicode
- lispPackages.cl-unification
- lispPackages.cl-utilities
- lispPackages.cl-vectors
- lispPackages.cl-webkit2
- lispPackages.cl-who
- lispPackages.cl-xmlspam
- lispPackages.cl_plus_ssl
- lispPackages.clack
- lispPackages.clack-handler-hunchentoot
- lispPackages.clack-socket
- lispPackages.clack-test
- lispPackages.clack-v1-compat
- lispPackages.clfswm
- lispPackages.closer-mop
- lispPackages.closure-common
- lispPackages.closure-html
- lispPackages.clsql
- lispPackages.clsql-postgresql
- lispPackages.clsql-postgresql-socket
- lispPackages.clsql-sqlite3
- lispPackages.clsql-uffi
- lispPackages.clss
- lispPackages.cluffer
- lispPackages.clump
- lispPackages.clump-2-3-tree
- lispPackages.clump-binary-tree
- lispPackages.clunit
- lispPackages.clunit2
- lispPackages.clwrapper
- lispPackages.clx
- lispPackages.clx-truetype
- lispPackages.collectors
- lispPackages.colorize
- lispPackages.command-line-arguments
- lispPackages.css-lite
- lispPackages.css-selectors
- lispPackages.css-selectors-simple-tree
- lispPackages.css-selectors-stp
- lispPackages.cxml (lispPackages.cxml_slash_test)
- lispPackages.cxml-stp
- lispPackages.dbd-mysql
- lispPackages.dbd-postgres
- lispPackages.dbd-sqlite3
- lispPackages.dbi
- lispPackages.dbi-test
- lispPackages.dbus
- lispPackages.dexador
- lispPackages.dissect
- lispPackages.djula
- lispPackages.do-urlencode
- lispPackages.documentation-utils
- lispPackages.drakma
- lispPackages.eager-future2
- lispPackages.enchant
- lispPackages.esrap
- lispPackages.esrap-peg
- lispPackages.external-program
- lispPackages.fare-csv
- lispPackages.fare-mop
- lispPackages.fare-quasiquote
- lispPackages.fare-quasiquote-extras
- lispPackages.fare-quasiquote-optima
- lispPackages.fare-quasiquote-readtable
- lispPackages.fare-utils
- lispPackages.fast-http
- lispPackages.fast-io
- lispPackages.fiasco
- lispPackages.file-attributes
- lispPackages.fiveam
- lispPackages.flexi-streams
- lispPackages.form-fiddle
- lispPackages.fset
- lispPackages.generic-cl
- lispPackages.gettext
- lispPackages.global-vars
- lispPackages.html-encode
- lispPackages.http-body
- lispPackages.hu_dot_dwim_dot_asdf
- lispPackages.hu_dot_dwim_dot_defclass-star
- lispPackages.hu_dot_dwim_dot_stefil
- lispPackages.hunchentoot
- lispPackages.idna
- lispPackages.ieee-floats
- lispPackages.inferior-shell
- lispPackages.introspect-environment
- lispPackages.iolib
- lispPackages.iolib_dot_asdf
- lispPackages.iolib_dot_base
- lispPackages.iolib_dot_common-lisp
- lispPackages.iolib_dot_conf
- lispPackages.iolib_dot_grovel
- lispPackages.ironclad
- lispPackages.iterate
- lispPackages.jonathan
- lispPackages.jpl-queues
- lispPackages.jpl-util
- lispPackages.kmrcl
- lispPackages.lack
- lispPackages.lack-component
- lispPackages.lack-middleware-backtrace
- lispPackages.lack-util
- lispPackages.let-plus
- lispPackages.lev
- lispPackages.lfarm-client
- lispPackages.lfarm-common
- lispPackages.lfarm-server
- lispPackages.lfarm-ssl
- lispPackages.lift
- lispPackages.lisp-namespace
- lispPackages.lisp-unit2
- lispPackages.local-time
- lispPackages.log4cl
- lispPackages.lparallel
- lispPackages.lquery
- lispPackages.map-set
- lispPackages.marshal
- lispPackages.md5
- lispPackages.metabang-bind
- lispPackages.metatilities-base
- lispPackages.mgl-pax
- lispPackages.misc-extensions
- lispPackages.mk-string-metrics
- lispPackages.moptilities
- lispPackages.more-conditions
- lispPackages.mt19937
- lispPackages.myway
- lispPackages.named-readtables
- lispPackages.net-telent-date
- lispPackages.net_dot_didierverna_dot_asdf-flv
- lispPackages.nibbles
- lispPackages.nyxt
- lispPackages.optima
- lispPackages.osicat
- lispPackages.parenscript
- lispPackages.parse-declarations-1_dot_0
- lispPackages.parse-number
- lispPackages.parser-combinators
- lispPackages.parser_dot_common-rules
- lispPackages.pcall
- lispPackages.pcall-queue
- lispPackages.plump
- lispPackages.postmodern
- lispPackages.proc-parse
- lispPackages.prove
- lispPackages.prove-asdf
- lispPackages.ptester
- lispPackages.puri
- lispPackages.pythonic-string-reader
- lispPackages.query-fs
- lispPackages.quicklisp
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- lispPackages.quri
- lispPackages.rfc2388
- lispPackages.rove
- lispPackages.rt
- lispPackages.s-sql (lispPackages.s-sql_slash_tests)
- lispPackages.s-sysdeps
- lispPackages.s-xml
- lispPackages.salza2
- lispPackages.serapeum
- lispPackages.simple-date (lispPackages.simple-date_slash_postgres-glue)
- lispPackages.simple-date-time
- lispPackages.simple-tasks
- lispPackages.smart-buffer
- lispPackages.split-sequence
- lispPackages.sqlite
- lispPackages.static-dispatch
- lispPackages.static-vectors
- lispPackages.stefil
- lispPackages.str
- lispPackages.string-case
- stumpwm (lispPackages.stumpwm)
- lispPackages.swank
- lispPackages.swap-bytes
- lispPackages.symbol-munger
- lispPackages.trivia
- lispPackages.trivia_dot_balland2006
- lispPackages.trivia_dot_level0
- lispPackages.trivia_dot_level1
- lispPackages.trivia_dot_level2
- lispPackages.trivia_dot_quasiquote
- lispPackages.trivia_dot_trivial
- lispPackages.trivial-arguments
- lispPackages.trivial-backtrace
- lispPackages.trivial-clipboard
- lispPackages.trivial-cltl2
- lispPackages.trivial-features
- lispPackages.trivial-file-size
- lispPackages.trivial-garbage
- lispPackages.trivial-gray-streams
- lispPackages.trivial-indent
- lispPackages.trivial-macroexpand-all
- lispPackages.trivial-main-thread
- lispPackages.trivial-mimes
- lispPackages.trivial-package-local-nicknames
- lispPackages.trivial-types
- lispPackages.trivial-utf-8
- lispPackages.trivial-with-current-source-form
- lispPackages.type-i
- lispPackages.uax-15
- lispPackages.uffi
- lispPackages.uiop
- lispPackages.unit-test
- lispPackages.unix-options
- lispPackages.unix-opts
- lispPackages.usocket
- lispPackages.usocket-server
- lispPackages.utilities_dot_print-items
- lispPackages.utilities_dot_print-tree
- lispPackages.uuid
- lispPackages.vom
- lispPackages.woo
- lispPackages.wookie
- lispPackages.xembed
- lispPackages.xkeyboard
- lispPackages.xml_dot_location
- lispPackages.xmls
- lispPackages.xpath (lispPackages.xpath_slash_test)
- lispPackages.xsubseq
- lispPackages.yacc
- lispPackages.yason
- lispPackages.zpb-ttf
- nyxt

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/lisp-modules/clwrapper/default.nix:5:3:
```
  |
5 |   buildPhase="";
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/lisp-modules/clwrapper/default.nix:7:3:
```
  |
7 |   installPhase=''
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/lisp-modules/clwrapper/default.nix:38:3:
```
   |
38 |   buildInputs = [which];
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/lisp-modules/clwrapper/default.nix:53:3:
```
   |
53 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
