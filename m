From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.60.0 -> 0.61.1
Date: Tue, 27 Apr 2021 06:18:51 +0000
Message-ID: <120825.c827344090@nixpkgs.nixlore.dev>
In-Reply-To: <120825@nixpkgs.nixlore.dev>
References: <120825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120825#issuecomment-827344090
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120825` at 9343871f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 120825` at 9343871f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
