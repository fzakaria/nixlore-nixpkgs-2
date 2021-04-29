From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.60.0 -> 0.62.0
Date: Thu, 29 Apr 2021 20:57:22 +0000
Message-ID: <121197.c829591065@nixpkgs.nixlore.dev>
In-Reply-To: <121197@nixpkgs.nixlore.dev>
References: <121197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121197#issuecomment-829591065
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121197` at 8f1d14a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libdnf
- microdnf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/libdnf/default.nix:15:45:
```
   |
15 |   patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
   |                                             ^
```
--------

Result of `nixpkgs-review pr 121197` at 8f1d14a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libdnf
- microdnf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/libdnf/default.nix:15:45:
```
   |
15 |   patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
   |                                             ^
```
