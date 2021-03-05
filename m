From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.zarith:_1.11_=E2=86=92_1.12?=
Date: Fri, 05 Mar 2021 11:29:05 +0000
Message-ID: <115176.c791360792@nixpkgs.nixlore.dev>
In-Reply-To: <115176@nixpkgs.nixlore.dev>
References: <115176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115176#issuecomment-791360792
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115176` at e26c5925 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- alt-ergo <https://gist.github.com/14b22c48a04b39d3330f6430687c4258>
- coq_8_13 <https://gist.github.com/b2d767255410aefacb2e7d6550ba63a2>
- dune-release <https://gist.github.com/4edf7ca0860d47e590d292ecac64cb2c>
- framac <https://gist.github.com/a701bb6c960c6aea2638762ebd6537bc>
- fstar <https://gist.github.com/6f0e26a29050d30f13cc06adb7043173>
- google-drive-ocamlfuse <https://gist.github.com/8058b3d56540a833a7ddaae3dd4cc3ae>
- jackline <https://gist.github.com/b405eb1f7bdf969b87575427739eda9c>
- libbap <https://gist.github.com/e0f3a7788424e4182dba8ce26e8856ca>
- opa <https://gist.github.com/ac22e26ffe1eb34dad96d58e688c3d42>
- python37Packages.bap <https://gist.github.com/6a90ef09f430abb333c5e8f380287288>
- python38Packages.bap <https://gist.github.com/d646521c2273caaaed0fc0c14f459827>
- python39Packages.bap <https://gist.github.com/ae06e27e3306667a106d79797346d4d7>
- why3 <https://gist.github.com/75238f247368cd93927fd083a35f9b64>

  4 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/compilers/opa/default.nix:45:3:
```
   |
45 |   configureFlags = [ "-ocamlfind ${ocamlPackages.findlib}/bin/ocamlfind" ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/opa/default.nix:18:15:
```
   |
18 |   patches = [ ./ocaml-4.03.patch ./ocaml-4.04.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/opa/default.nix:18:34:
```
   |
18 |   patches = [ ./ocaml-4.03.patch ./ocaml-4.04.patch ];
   |                                  ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/opa/default.nix:74:5:
```
   |
74 |     license = lib.licenses.gpl3;
   |     ^
```
