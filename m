From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 07 Apr 2022 21:19:31 +0000
Message-ID: <161977.c1092209346@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1092209346
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/78ipszxkb5y7pdal5m334s5xpzlszawl-ocaml-4.09.1.drv' failed with exit code 2;
       last 10 log lines:
       > make[4]: *** [Makefile:343: roots_nat_n.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[4]: Leaving directory '/private/tmp/nix-build-ocaml-4.09.1.drv-0/ocaml-4.09.1/runtime'
       > make[3]: *** [Makefile:1002: makeruntimeopt] Error 2
       > make[3]: Leaving directory '/private/tmp/nix-build-ocaml-4.09.1.drv-0/ocaml-4.09.1'
       > make[2]: *** [Makefile:415: opt.opt] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-ocaml-4.09.1.drv-0/ocaml-4.09.1'
       > make[1]: *** [Makefile:466: world.opt] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-ocaml-4.09.1.drv-0/ocaml-4.09.1'
       > make: *** [/nix/store/0rawfy9g1y4c2h4s60sjm6m80cri92n3-Makefile.nixpkgs:16: nixpkgs_world_bootstrap_world_opt] Error 2
       For full logs, run 'nix log /nix/store/78ipszxkb5y7pdal5m334s5xpzlszawl-ocaml-4.09.1.drv'.
error: 1 dependencies of derivation '/nix/store/h8sr7v7y6w2dryhgjsvqd6jvb54b29dk-camlp5-7.14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z1vp1kwhsmwlhk1f37p9dnm134z2psj2-ocaml-findlib-1.9.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/dianamifb7amz35ykhi31nfrlvq99r92-dune-2.9.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/5q4q2yii0qmgiw7yrdms1idf2zb7vg5b-lablgtk-2.18.12.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ardy43jkgrlv2lcqc638ixn73j3dyhmy-ocaml4.09.1-num-1.1.drv' failed to build
error: 5 dependencies of derivation '/nix/store/s17g0a3zlxs4glhir81qansfk3l9nkp2-coq-8.8.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/aywhp0spv95s1xbfi82c99vm6sqhfv9x-ocaml4.09.1-result-1.5.drv' failed to build
error: 4 dependencies of derivation '/nix/store/3k34zf0v4qb4gvm11nb8c72nzmk1zwmq-ocaml4.09.1-csexp-1.5.1.drv' failed to build
error: 5 dependencies of derivation '/nix/store/6qa2gabs5aq5xv562hg31d1p0r8gvg5w-ocaml4.09.1-dune-configurator-2.9.3.drv' failed to build
error: 4 dependencies of derivation '/nix/store/7vf45k7jnlbmd3nffcy6gkn2naqzxpi4-ocaml4.09.1-cairo2-0.6.2.drv' failed to build
error: 5 dependencies of derivation '/nix/store/fv6kbrzxxgl5q28zf5yyv9a5nf1pqx7x-ocaml4.09.1-lablgtk3-3.1.2.drv' failed to build
error: 5 dependencies of derivation '/nix/store/vs4vysfliv93626j233ds2dzls8n3frd-ocaml4.09.1-lablgtk3-sourceview3-3.1.2.drv' failed to build
error: 5 dependencies of derivation '/nix/store/rz4gdhqd8s3nqrc6537ya0p31pblni2k-coq-8.7.2.drv' failed to build
error: 5 dependencies of derivation '/nix/store/5x3mlrhfg4y5gvzng3cz75z0xpa6k4cr-coq-8.9.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/dnh10w77lkh0ws2xlv8fw3g1500xf5c7-coq-8.10.2.drv' failed to build
```

```
$ nix log /nix/store/78ipszxkb5y7pdal5m334s5xpzlszawl-ocaml-4.09.1.drv | tail -n 1000 | ix      
http://ix.io/3Uzg
```
