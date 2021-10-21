From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicklisp: 2021-08-07 -> 2021-10-21
Date: Thu, 21 Oct 2021 07:34:32 +0000
Message-ID: <142445.c948338266@nixpkgs.nixlore.dev>
In-Reply-To: <142445@nixpkgs.nixlore.dev>
References: <142445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142445#issuecomment-948338266
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142445` at 47e8e397 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clfswm <https://gist.github.com/c14a31608f495183577acb6bf0f6f72c>

  139 packages built successfully:

- lispPackages._3bmd
- lispPackages._3bmd-ext-code-blocks
- lispPackages.access
- lispPackages.agutil
- lispPackages.arnesi
- lispPackages.array-operations
- lispPackages.buildnode
- lispPackages.buildnode-xhtml
- lispPackages.check-it
- lispPackages.cl-ansi-text
- lispPackages.cl-async (lispPackages.cl-async-base ,lispPackages.cl-async-util)
- lispPackages.cl-async-repl
- lispPackages.cl-async-ssl
- lispPackages.cl-cffi-gtk
- lispPackages.cl-cffi-gtk-gdk
- lispPackages.cl-cffi-gtk-gdk-pixbuf
- lispPackages.cl-cffi-gtk-gio
- lispPackages.cl-cffi-gtk-gobject
- lispPackages.cl-cffi-gtk-pango
- lispPackages.cl-colors2
- lispPackages.cl-containers
- lispPackages.cl-cuda
- lispPackages.cl-dbi
- lispPackages.cl-digraph
- lispPackages.cl-environments
- lispPackages.cl-form-types
- lispPackages.cl-fuse
- lispPackages.cl-fuse-meta-fs
- lispPackages.cl-hooks
- lispPackages.cl-l10n
- lispPackages.cl-locale
- lispPackages.cl-num-utils
- lispPackages.cl-pdf
- lispPackages.cl-postgres (lispPackages.cl-postgres_slash_tests)
- lispPackages.cl-postgres_plus_local-time
- lispPackages.cl-protobufs
- lispPackages.cl-smt-lib
- lispPackages.cl-smtp
- lispPackages.cl-test-more
- lispPackages.cl-typesetting
- lispPackages.cl-webkit2
- lispPackages.cl_plus_ssl
- lispPackages.clack
- lispPackages.clfswm
- lispPackages.closer-mop
- lispPackages.clunit2
- lispPackages.clx
- lispPackages.clx-truetype
- lispPackages.collectors
- lispPackages.css-selectors
- lispPackages.css-selectors-simple-tree
- lispPackages.css-selectors-stp
- lispPackages.dbd-mysql
- lispPackages.dbd-postgres
- lispPackages.dbd-sqlite3
- lispPackages.dbi
- lispPackages.dbi-test
- lispPackages.dbus
- lispPackages.dexador
- lispPackages.djula
- lispPackages.drakma
- lispPackages.esrap
- lispPackages.esrap-peg
- lispPackages.fare-mop
- lispPackages.fare-quasiquote-extras
- lispPackages.fare-quasiquote-optima
- lispPackages.fast-http
- lispPackages.generic-cl
- lispPackages.generic-cl_dot_arithmetic
- lispPackages.generic-cl_dot_collector
- lispPackages.generic-cl_dot_comparison
- lispPackages.generic-cl_dot_container
- lispPackages.generic-cl_dot_internal
- lispPackages.generic-cl_dot_iterator
- lispPackages.generic-cl_dot_lazy-seq
- lispPackages.generic-cl_dot_map
- lispPackages.generic-cl_dot_math
- lispPackages.generic-cl_dot_object
- lispPackages.generic-cl_dot_sequence
- lispPackages.generic-cl_dot_set
- lispPackages.http-body
- lispPackages.hunchentoot
- lispPackages.inferior-shell
- lispPackages.ironclad
- lispPackages.lack
- lispPackages.lack-component
- lispPackages.lack-middleware-backtrace
- lispPackages.lack-util
- lispPackages.lfarm-ssl
- lispPackages.lisp-namespace
- lispPackages.lla
- lispPackages.log4cl
- lispPackages.marshal
- lispPackages.mgl
- lispPackages.mgl-mat
- lispPackages.mgl-pax
- lispPackages.moptilities
- lispPackages.more-conditions
- lispPackages.nyxt
- lispPackages.optima
- lispPackages.osicat
- lispPackages.parachute
- lispPackages.parser_dot_common-rules
- lispPackages.physical-quantities
- lispPackages.postmodern
- lispPackages.prove
- lispPackages.query-fs
- lispPackages.quicklisp
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- lispPackages.rove
- lispPackages.s-sql (lispPackages.s-sql_slash_tests)
- lispPackages.salza2
- lispPackages.serapeum
- lispPackages.simple-date (lispPackages.simple-date_slash_postgres-glue)
- lispPackages.smart-buffer
- lispPackages.static-dispatch
- stumpwm (lispPackages.stumpwm)
- lispPackages.sycamore
- lispPackages.trivia
- lispPackages.trivia_dot_balland2006
- lispPackages.trivia_dot_level0
- lispPackages.trivia_dot_level1
- lispPackages.trivia_dot_level2
- lispPackages.trivia_dot_quasiquote
- lispPackages.trivia_dot_trivial
- lispPackages.trivial-utf-8
- lispPackages.trivial-with-current-source-form
- lispPackages.type-i
- lispPackages.uax-15
- lispPackages.uuid
- lispPackages.vecto
- lispPackages.woo
- lispPackages.wookie
- lispPackages.xembed
- lispPackages.xkeyboard
- lispPackages.xml_dot_location
- lispPackages.zpng
- nyxt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 142445` at 47e8e397 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clfswm <https://gist.github.com/fabf9a9ab426e55fc91626bca69897fa>

  1 package built successfully:

- nyxt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
