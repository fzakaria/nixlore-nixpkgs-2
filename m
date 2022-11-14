From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sbclPackages: mark some failing packages as broken
Date: Mon, 14 Nov 2022 22:12:41 +0000
Message-ID: <201101.c1314477545@nixpkgs.nixlore.dev>
In-Reply-To: <201101@nixpkgs.nixlore.dev>
References: <201101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201101#issuecomment-1314477545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this looks good! Thanks for the quick turn around.

---

Result of `nixpkgs-review pr 201101` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- lispPackages_new.sbclPackages.cl-gimei_slash_test
- lispPackages_new.sbclPackages.cl-quil_slash_tools
- lispPackages_new.sbclPackages.cl-quil_slash_tools-tests
- lispPackages_new.sbclPackages.cl-random
- lispPackages_new.sbclPackages.cl-random-tests
- lispPackages_new.sbclPackages.imago_slash_jupyter
- lispPackages_new.sbclPackages.lisp-chat_slash_client
- lispPackages_new.sbclPackages.litterae_slash_tests
- lispPackages_new.sbclPackages.math
- lispPackages_new.sbclPackages.math_slash_docs
- lispPackages_new.sbclPackages.math_slash_ls-gsll
- lispPackages_new.sbclPackages.math_slash_tests
- lispPackages_new.sbclPackages.monomyth_slash_basic-example-master
- lispPackages_new.sbclPackages.monomyth_slash_basic-example-worker
- lispPackages_new.sbclPackages.monomyth_slash_tests
- lispPackages_new.sbclPackages.quilc
- lispPackages_new.sbclPackages.quilc-tests
- lispPackages_new.sbclPackages.torrents_slash_tk
- lispPackages_new.sbclPackages.wayflan-client_slash_examples

  89 packages built:

- lispPackages_new.sbclPackages.a-cl-cairo2-loader
- lispPackages_new.sbclPackages.ahungry-fleece
- lispPackages_new.sbclPackages.antik
- lispPackages_new.sbclPackages.cl-ana
- lispPackages_new.sbclPackages.cl-ana_dot_calculus
- lispPackages_new.sbclPackages.cl-ana_dot_csv-table
- lispPackages_new.sbclPackages.cl-ana_dot_error-propogation
- lispPackages_new.sbclPackages.cl-ana_dot_fitting
- lispPackages_new.sbclPackages.cl-ana_dot_hdf-cffi
- lispPackages_new.sbclPackages.cl-ana_dot_hdf-table
- lispPackages_new.sbclPackages.cl-ana_dot_hdf-typespec
- lispPackages_new.sbclPackages.cl-ana_dot_hdf-utils
- lispPackages_new.sbclPackages.cl-ana_dot_histogram
- lispPackages_new.sbclPackages.cl-ana_dot_linear-algebra
- lispPackages_new.sbclPackages.cl-ana_dot_lorentz
- lispPackages_new.sbclPackages.cl-ana_dot_makeres
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-block
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-branch
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-graphviz
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-macro
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-progress
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-table
- lispPackages_new.sbclPackages.cl-ana_dot_makeres-utils
- lispPackages_new.sbclPackages.cl-ana_dot_math-functions
- lispPackages_new.sbclPackages.cl-ana_dot_ntuple-table
- lispPackages_new.sbclPackages.cl-ana_dot_plotting
- lispPackages_new.sbclPackages.cl-ana_dot_quantity
- lispPackages_new.sbclPackages.cl-ana_dot_serialization
- lispPackages_new.sbclPackages.cl-ana_dot_spline
- lispPackages_new.sbclPackages.cl-ana_dot_statistical-learning
- lispPackages_new.sbclPackages.cl-ana_dot_statistics
- lispPackages_new.sbclPackages.cl-ana_dot_table-utils
- lispPackages_new.sbclPackages.cl-ana_dot_table-viewing
- lispPackages_new.sbclPackages.cl-base16
- lispPackages_new.sbclPackages.cl-cairo2
- lispPackages_new.sbclPackages.cl-cairo2-demos
- lispPackages_new.sbclPackages.cl-cairo2-xlib
- lispPackages_new.sbclPackages.cl-freetype2
- lispPackages_new.sbclPackages.cl-freetype2-tests
- lispPackages_new.sbclPackages.cl-gimei
- lispPackages_new.sbclPackages.cl-gtk2-gdk
- lispPackages_new.sbclPackages.cl-gtk2-glib
- lispPackages_new.sbclPackages.cl-gtk2-pango
- lispPackages_new.sbclPackages.cl-libxml2
- lispPackages_new.sbclPackages.cl-libxml2-test
- lispPackages_new.sbclPackages.cl-libyaml
- lispPackages_new.sbclPackages.cl-libyaml-test
- lispPackages_new.sbclPackages.cl-myriam
- lispPackages_new.sbclPackages.cl-pango
- lispPackages_new.sbclPackages.cl-readline
- lispPackages_new.sbclPackages.cl-rsvg2
- lispPackages_new.sbclPackages.cl-rsvg2-pixbuf
- lispPackages_new.sbclPackages.cl-rsvg2-test
- lispPackages_new.sbclPackages.cl-rules
- lispPackages_new.sbclPackages.cl-rules-test
- lispPackages_new.sbclPackages.cl-yaml
- lispPackages_new.sbclPackages.cl-yaml-test
- lispPackages_new.sbclPackages.clinch-cairo
- lispPackages_new.sbclPackages.clinch-pango
- lispPackages_new.sbclPackages.common-lisp-jupyter
- lispPackages_new.sbclPackages.cytoscape-clj
- lispPackages_new.sbclPackages.dml
- lispPackages_new.sbclPackages.duologue-readline
- lispPackages_new.sbclPackages.gsll
- lispPackages_new.sbclPackages.injection
- lispPackages_new.sbclPackages.injection-test
- lispPackages_new.sbclPackages.kekule-clj
- lispPackages_new.sbclPackages.lisp-chat
- lispPackages_new.sbclPackages.litterae
- lispPackages_new.sbclPackages.monomyth
- lispPackages_new.sbclPackages.openapi-parser
- lispPackages_new.sbclPackages.openapi-parser-tests
- lispPackages_new.sbclPackages.pzmq
- lispPackages_new.sbclPackages.pzmq-compat
- lispPackages_new.sbclPackages.pzmq-examples
- lispPackages_new.sbclPackages.pzmq-test
- lispPackages_new.sbclPackages.replic
- lispPackages_new.sbclPackages.replic-test
- lispPackages_new.sbclPackages.rpcq
- lispPackages_new.sbclPackages.rpcq-tests
- lispPackages_new.sbclPackages.sanitize
- lispPackages_new.sbclPackages.sanitize-test
- lispPackages_new.sbclPackages.skeleton
- lispPackages_new.sbclPackages.text-subsystem-generate-font
- lispPackages_new.sbclPackages.torrents
- lispPackages_new.sbclPackages.torrents-test
- lispPackages_new.sbclPackages.xfactory
- lispPackages_new.sbclPackages.xfactory-test
- lispPackages_new.sbclPackages.xoverlay
