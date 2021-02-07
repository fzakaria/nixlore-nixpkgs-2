From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pikepdf: 2.2.0 -> 2.5.2
Date: Sun, 07 Feb 2021 14:21:17 +0000
Message-ID: <112305.c774682100@nixpkgs.nixlore.dev>
In-Reply-To: <112305@nixpkgs.nixlore.dev>
References: <112305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112305#issuecomment-774682100
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112305` at 6eee9edf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- img2pdf <https://gist.github.com/235cf05953a384a974c15fe3a887b543> (python38Packages.img2pdf)
- ocrmypdf <https://gist.github.com/63bfa360b098cd44f5267255109023d3>
- pdfarranger <https://gist.github.com/bd5b531d41657b2a98842a79d0e42684>
- python37Packages.img2pdf <https://gist.github.com/3817a456b884b7e2e6d43315bbb55eba>
- python37Packages.pikepdf <https://gist.github.com/a77034ad415658d714246a4e80d7c559>
- python38Packages.pikepdf <https://gist.github.com/ec9a499d0909bf83ef8039b655dfa67a>
- python39Packages.img2pdf <https://gist.github.com/fd1df5bda015fae0cffad6d74e9add89>
- python39Packages.pikepdf <https://gist.github.com/b4b5cf76dc9f928e13391130d326d554>

  3 warnings produced:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/text/ocrmypdf/default.nix:75:5:
```
   |
75 |     (substituteAll {
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/img2pdf/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl2;
   |     ^
```
