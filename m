From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_12: use ppxlib 0.22.0
Date: Thu, 18 Mar 2021 15:17:41 +0000
Message-ID: <116730.c802012482@nixpkgs.nixlore.dev>
In-Reply-To: <116730@nixpkgs.nixlore.dev>
References: <116730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116730#issuecomment-802012482
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fixed by this PR:
```
ocaml4.12.0-hacl_x25519-0.2.0
ocaml4.12.0-irmin-2.5.1
ocaml4.12.0-jingoo-1.4.2
ocaml4.12.0-jwto-0.3.0
ocaml4.12.0-ppx_deriving-5.1
ocaml4.12.0-ppx_deriving_protobuf-3.0.0
ocaml4.12.0-ppx_deriving_yojson-3.6.1
ocaml4.12.0-ppx_irmin-2.5.1
ocaml4.12.0-ppx_repr-0.2.1
```
New build failures:
```
ocaml4.12.0-accessor-0.14.1
ocaml4.12.0-accessor_base-0.14.1
ocaml4.12.0-angstrom-async-0.15.0
ocaml4.12.0-arp-2.3.1
ocaml4.12.0-async-0.14.0
ocaml4.12.0-async_extra-0.14.0
ocaml4.12.0-async_find-0.14.0
ocaml4.12.0-async_inotify-0.14.0
ocaml4.12.0-async_interactive-0.14.0
ocaml4.12.0-async_kernel-0.14.0
ocaml4.12.0-async_rpc_kernel-0.14.0
ocaml4.12.0-async_sendfile-0.14.0
ocaml4.12.0-async_shell-0.14.0
ocaml4.12.0-async_smtp-0.14.0
ocaml4.12.0-async_ssl-0.14.0
ocaml4.12.0-async_unix-0.14.0
ocaml4.12.0-bap-2.2.0
ocaml4.12.0-base_bigstring-0.14.0
ocaml4.12.0-base_quickcheck-0.14.0
ocaml4.12.0-bignum-0.14.0
ocaml4.12.0-bin_prot-0.14.0
ocaml4.12.0-biocaml-0.11.1
ocaml4.12.0-bistro-0.5.0
ocaml4.12.0-cfstream-1.3.1
ocaml4.12.0-cinaps-0.14.0
ocaml4.12.0-cohttp-2.5.5
ocaml4.12.0-cohttp-async-2.5.5
ocaml4.12.0-cohttp-lwt-2.5.5
ocaml4.12.0-conduit-2.2.2
ocaml4.12.0-conduit-async-2.2.2
ocaml4.12.0-conduit-lwt-2.2.2
ocaml4.12.0-core-0.14.1
ocaml4.12.0-core_bench-0.14.0
ocaml4.12.0-core_extended-0.14.0
ocaml4.12.0-core_kernel-0.14.1
ocaml4.12.0-csvfields-0.14.0
ocaml4.12.0-delimited_parsing-0.14.0
ocaml4.12.0-ecaml-0.14.0
ocaml4.12.0-email_message-0.14.0
ocaml4.12.0-emile-1.1
ocaml4.12.0-ethernet-2.2.0
ocaml4.12.0-expect_test_helpers_async-0.14.0
ocaml4.12.0-expect_test_helpers_core-0.14.0
ocaml4.12.0-higher_kinded-0.14.1
ocaml4.12.0-incremental-0.14.0
ocaml4.12.0-incr_map-0.14.0
ocaml4.12.0-incr_select-0.14.0
ocaml4.12.0-ipaddr-5.0.1
ocaml4.12.0-ipaddr-cstruct-5.0.1
ocaml4.12.0-ipaddr-sexp-5.0.1
ocaml4.12.0-jst-config-0.14.0
ocaml4.12.0-macaddr-5.0.1
ocaml4.12.0-macaddr-cstruct-5.0.1
ocaml4.12.0-macaddr-sexp-5.0.1
ocaml4.12.0-metrics-mirage-0.2.0
ocaml4.12.0-mirage-net-3.0.1
ocaml4.12.0-mirage-protocols-5.0.0
ocaml4.12.0-mirage-stack-2.2.0
ocaml4.12.0-mirage-types-3.10.1
ocaml4.12.0-mirage-types-lwt-3.10.1
ocaml4.12.0-mirage-vnetif-0.5.0
ocaml4.12.0-opium_kernel-0.18.0
ocaml4.12.0-patience_diff-0.14.0
ocaml4.12.0-posixat-0.14.0
ocaml4.12.0-ppx_accessor-0.14.2
ocaml4.12.0-ppx_assert-0.14.0
ocaml4.12.0-ppx_bap-0.14
ocaml4.12.0-ppx_base-0.14.0
ocaml4.12.0-ppx_bench-0.14.1
ocaml4.12.0-ppx_bin_prot-0.14.0
ocaml4.12.0-ppx_bitstring-4.0.1
ocaml4.12.0-ppx_custom_printf-0.14.0
ocaml4.12.0-ppx_expect-0.14.0
ocaml4.12.0-ppx_hash-0.14.0
ocaml4.12.0-ppx_inline_test-0.14.1
ocaml4.12.0-ppx_jane-0.14.0
ocaml4.12.0-ppx_log-0.14.0
ocaml4.12.0-ppx_module_timer-0.14.0
ocaml4.12.0-ppx_optcomp-0.14.0
ocaml4.12.0-ppx_sexp_conv-0.14.1
ocaml4.12.0-ppx_sexp_message-0.14.0
ocaml4.12.0-ppx_sexp_value-0.14.0
ocaml4.12.0-ppx_string-0.14.1
ocaml4.12.0-ppx_typerep_conv-0.14.1
ocaml4.12.0-protocol_version_header-0.14.0
ocaml4.12.0-re2-0.14.0
ocaml4.12.0-re2_stable-0.14.0
ocaml4.12.0-resource_cache-0.14.0
ocaml4.12.0-sexp-0.14.0
ocaml4.12.0-sexp_diff_kernel-0.14.0
ocaml4.12.0-sexp_macro-0.14.0
ocaml4.12.0-sexp_pretty-0.14.0
ocaml4.12.0-sexp_select-0.14.0
ocaml4.12.0-shell-0.14.0
ocaml4.12.0-shexp-0.14.0
ocaml4.12.0-spawn-0.13.0
ocaml4.12.0-splay_tree-0.14.0
ocaml4.12.0-splittable_random-0.14.0
ocaml4.12.0-textutils-0.14.0
ocaml4.12.0-time_now-0.14.0
ocaml4.12.0-timezone-0.14.0
ocaml4.12.0-topological_sort-0.14.0
ocaml4.12.0-tuntap-2.0.0
ocaml4.12.0-uri-sexp-4.0.0
ocaml4.12.0-vcaml-0.14.0
ocaml4.12.0-vchan-6.0.0
ocaml4.12.0-yaml-2.1.0
ocaml4.12.0-zstandard-0.14.0
```
Still broken:
```
ocaml4.12.0-accessor_async-0.14.1
ocaml4.12.0-accessor_core-0.14.1
ocaml4.12.0-asn1-combinators-0.2.5
ocaml4.12.0-async_js-0.14.0
ocaml4.12.0-awa-0.0.1
ocaml4.12.0-awa-lwt-0.0.1
ocaml4.12.0-awa-mirage-0.0.1
ocaml4.12.0-bonsai-0.14.0
ocaml4.12.0-ca-certs-0.2.0
ocaml4.12.0-caqti-1.3.0
ocaml4.12.0-caqti-async-1.3.0
ocaml4.12.0-caqti-driver-mariadb-1.3.0
ocaml4.12.0-caqti-dynload-1.3.0
ocaml4.12.0-caqti-lwt-1.3.0
ocaml4.12.0-caqti-type-calendar-1.2.0
ocaml4.12.0-cohttp-lwt-unix-2.5.5
ocaml4.12.0-conduit-lwt-unix-2.2.2
ocaml4.12.0-crunch-3.1.0
ocaml4.12.0-curly-0.2.0
ocaml4.12.0-elpi-1.13.0
ocaml4.12.0-fiat-p256-0.2.1
ocaml4.12.0-functoria-3.1.1
ocaml4.12.0-functoria-runtime-3.1.1
ocaml4.12.0-graphql-cohttp-0.13.0
ocaml4.12.0-incr_dom-0.14.0
ocaml4.12.0-irmin-chunk-2.5.1
ocaml4.12.0-irmin-fs-2.5.1
ocaml4.12.0-irmin-graphql-2.5.1
ocaml4.12.0-irmin-layers-2.5.1
ocaml4.12.0-irmin-mirage-2.5.1
ocaml4.12.0-irmin-test-2.5.1
ocaml4.12.0-js_of_ocaml-3.8.0
ocaml4.12.0-js_of_ocaml-compiler-3.8.0
ocaml4.12.0-js_of_ocaml-lwt-3.8.0
ocaml4.12.0-js_of_ocaml-ppx-3.8.0
ocaml4.12.0-js_of_ocaml-ppx_deriving_json-3.8.0
ocaml4.12.0-js_of_ocaml-tyxml-3.8.0
ocaml4.12.0-metrics-unix-0.2.0
ocaml4.12.0-mirage-3.10.1
ocaml4.12.0-mirage-crypto-pk-0.8.10
ocaml4.12.0-mirage-crypto-rng-0.8.10
ocaml4.12.0-mirage-crypto-rng-async-0.8.10
ocaml4.12.0-mirage-crypto-rng-mirage-0.8.10
ocaml4.12.0-mirage-logs-1.2.0
ocaml4.12.0-mirage-runtime-3.10.1
ocaml4.12.0-mirage-unix-4.0.0
ocaml4.12.0-mtime-1.2.0
ocaml4.12.0-ocplib-json-typed-browser-0.7.1
ocaml4.12.0-opium-0.18.0
ocaml4.12.0-otr-0.3.8
ocaml4.12.0-pgocaml-4.2.2
ocaml4.12.0-pgocaml_ppx-4.2.2
ocaml4.12.0-ppx_deriving_rpc-8.0.0
ocaml4.12.0-ppx_import-1.7.1
ocaml4.12.0-progress-0.1.1
ocaml4.12.0-ptime-0.8.5
ocaml4.12.0-rpclib-lwt-8.0.0
ocaml4.12.0-syslog-message-1.1.0
ocaml4.12.0-tls-0.12.8
ocaml4.12.0-tls-mirage-0.12.8
ocaml4.12.0-vg-0.9.4
ocaml4.12.0-virtual_dom-0.14.0
ocaml4.12.0-visitors-20210127
ocaml4.12.0-webmachine-0.7.0
ocaml4.12.0-x509-0.11.2
```
Seems like we are not yet ready to upgrade `ppxlib` to 0.22.0 and a lot of packages are not yet broken prior to this change contrary to what I was estimating.

Seems like we need to find another solution?!
