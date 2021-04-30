From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.3.3 -> 1.4.0
Date: Fri, 30 Apr 2021 04:10:48 +0000
Message-ID: <121231.c829791477@nixpkgs.nixlore.dev>
In-Reply-To: <121231@nixpkgs.nixlore.dev>
References: <121231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121231#issuecomment-829791477
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121231` at 4b8814f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- framac <https://gist.github.com/9c214d58b80e15a6a575dae2f24cc238>

  1 package built successfully:

- why3

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'js_of_ocaml.ppx' doesn't match anything in file 'Makefile.in'
Near pkgs/applications/science/logic/why3/default.nix:43:0:
```
   |
43 |     description = "A platform for deductive program verification";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/logic/why3/default.nix:1:26:
```
  |
1 | { callPackage, fetchurl, fetchpatch, lib, stdenv
  |                          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/logic/why3/default.nix:45:5:
```
   |
45 |     license     = licenses.lgpl21;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121231` at 4b8814f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- framac <https://gist.github.com/7b258d488e64672a64079615e2ed8eff>

  1 package built successfully:

- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
