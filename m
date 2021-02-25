From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt515 compatibility for qpdfview 0.4.18
Date: Thu, 25 Feb 2021 21:38:33 +0000
Message-ID: <114406.c786245232@nixpkgs.nixlore.dev>
In-Reply-To: <114406@nixpkgs.nixlore.dev>
References: <114406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114406#issuecomment-786245232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114406` at bf8c24d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qpdfview <https://gist.github.com/37967b4e4bec05e4d8ca551f6f1f86b6>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/qpdfview/default.nix:17:15:
```
   |
17 |   patches = [ ./qpdfview-qt515-compat.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/qpdfview/default.nix:44:5:
```
   |
44 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 114406` at bf8c24d3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qpdfview <https://gist.github.com/a1934aa562a2f43e94f35ae7ccfbb0a1>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/qpdfview/default.nix:17:15:
```
   |
17 |   patches = [ ./qpdfview-qt515-compat.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/qpdfview/default.nix:44:5:
```
   |
44 |     license = lib.licenses.gpl2;
   |     ^
```
