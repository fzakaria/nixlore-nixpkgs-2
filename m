From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcad: 3.25.2.0 -> 3.26.0.1
Date: Tue, 09 Mar 2021 13:09:37 +0000
Message-ID: <115507.c793877174@nixpkgs.nixlore.dev>
In-Reply-To: <115507@nixpkgs.nixlore.dev>
References: <115507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115507#issuecomment-793877174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115507` at be769aa2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qcad <https://gist.github.com/2a65efd23c4d88a0893cfe72ef16f0a9>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/qcad/default.nix:28:5:
```
   |
28 |     ./application-dir.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/qcad/default.nix:98:5:
```
   |
98 |     license = licenses.gpl3;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/misc/qcad/default.nix:93:3:
```
   |
93 |   enableParallelBuilding = true;
   |   ^
```
