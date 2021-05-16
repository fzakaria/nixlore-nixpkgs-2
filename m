From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.7.4 -> 1.7.5
Date: Sun, 16 May 2021 04:42:21 +0000
Message-ID: <123193.c841765446@nixpkgs.nixlore.dev>
In-Reply-To: <123193@nixpkgs.nixlore.dev>
References: <123193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123193#issuecomment-841765446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123193` at 1eb7ec68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fluent-bit

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/fluent-bit/default.nix:16:45:
```
   |
16 |   patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];
   |                                             ^
```
--------

Result of `nixpkgs-review pr 123193` at 1eb7ec68 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fluent-bit

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/fluent-bit/default.nix:16:45:
```
   |
16 |   patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];
   |                                             ^
```
