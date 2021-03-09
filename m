From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgt: 1.0.79 -> 1.0.80
Date: Tue, 09 Mar 2021 23:13:56 +0000
Message-ID: <115639.c794587192@nixpkgs.nixlore.dev>
In-Reply-To: <115639@nixpkgs.nixlore.dev>
References: <115639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115639#issuecomment-794587192
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115639` at b721ddee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tgt <https://gist.github.com/713c3b44b9463b3f1b148c96cbf51b0e>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/tgt/default.nix:55:5:
```
   |
55 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `rdma-core`.
Near pkgs/tools/networking/tgt/default.nix:2:33:
```
  |
2 | , docbook_xsl, coreutils, lsof, rdma-core, makeWrapper, sg3_utils, util-linux
  |                                 ^
```
- warning: unused-argument

Unused argument: `util-linux`.
Near pkgs/tools/networking/tgt/default.nix:2:68:
```
  |
2 | , docbook_xsl, coreutils, lsof, rdma-core, makeWrapper, sg3_utils, util-linux
  |                                                                    ^
```
