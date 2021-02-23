From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.6.8 -> 1.7.1
Date: Tue, 23 Feb 2021 02:25:45 +0000
Message-ID: <114060.c783831904@nixpkgs.nixlore.dev>
In-Reply-To: <114060@nixpkgs.nixlore.dev>
References: <114060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114060#issuecomment-783831904
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114060` at 02ae2505 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fluent-bit <https://gist.github.com/ba0f884bf1296b0d5cad8d30dd4eaed6>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/fluent-bit/default.nix:16:45:
```
   |
16 |   patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];
   |                                             ^
```
--------

Result of `nixpkgs-review pr 114060` at 02ae2505 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fluent-bit <https://gist.github.com/54cd8b1d236d2e29a8e0cf1ff7eaf479>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/fluent-bit/default.nix:16:45:
```
   |
16 |   patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];
   |                                             ^
```
