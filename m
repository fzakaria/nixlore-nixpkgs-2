From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.7.6 -> 1.7.9
Date: Wed, 23 Jun 2021 04:47:46 +0000
Message-ID: <127865.c866518506@nixpkgs.nixlore.dev>
In-Reply-To: <127865@nixpkgs.nixlore.dev>
References: <127865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127865#issuecomment-866518506
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127865` at 54eae444 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 127865` at 54eae444 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
