From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.curly:_unstable-2019-11-14_?= =?utf-8?q?=E2=86=92_0.2.0?=
Date: Thu, 29 Oct 2020 18:09:58 +0000
Message-ID: <102081.c718929947@nixpkgs.nixlore.dev>
In-Reply-To: <102081@nixpkgs.nixlore.dev>
References: <102081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102081#issuecomment-718929947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102081` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- dune-release
- ocamlPackages.curly
```
builder for '/nix/store/9081d5r67g1y5phj1g9skk00f93lbqmr-ocaml4.10.0-x509-0.11.2.drv' failed with exit code 1; last 10 log lines:                                                             setting SOURCE_DATE_EPOCH to timestamp 1589460357 of file x509-v0.11.2/x509.opam
  patching sources
  configuring
  no configure script, doing nothing
  building
      ocamlopt lib/.x509.objs/native/x509__.{cmx,o} (exit 2)
  (cd _build/default && /nix/store/73wmqn80qnyywp3lyhzhianby333p7dz-ocaml-4.10.0/bin/ocamlopt.opt -w -40 -w -49 -nopervasives -nostdlib -g -I lib/.x509.objs/byte -I lib/.x509.objs/native -I lib/.x509.objs/public_cmi -intf-suffix .ml-gen -no-alias-deps -o lib/.x509.objs/native/x509__.cmx -c -impl lib/x509__.ml-gen)
  File "lib/x509__.ml-gen", line 1:
  Error: I/O error: as  -o 'lib/.x509.objs/native/x509__.o' '/build/camlasmff4ce6.s': No such file or directory
  Done: 137/180 (jobs: 1)
cannot build derivation '/nix/store/6dg4cjjjcb9zb66nrjk6ahvk2ndb2rma-ocaml4.10.0-tls-0.12.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/grzcvazlccd53ghc9kp4g2y3i6jhm3rm-ocaml4.10.0-conduit-lwt-unix-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8nnscwybg94j2z4jy9axxxirm20p23lq-ocaml4.10.0-cohttp-lwt-unix-2.5.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8jp75p424zkm53wc4p5zkmp3lyiz8vfl-ocaml4.10.0-curly-0.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xc9c066wbampwbirswqy2q3k5a8d0fzb-ocaml4.10.0-dune-release-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/asr77082xwd8cj4axcjnrh0ar5gz15y5-env.drv': 2 dependencies couldn't be built
[2 built (1 failed), 105 copied (1108.4 MiB), 212.3 MiB DL]
error: build of '/nix/store/asr77082xwd8cj4axcjnrh0ar5gz15y5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/102081
2 packages failed to build:
dune-release ocamlPackages.curly
```
