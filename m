From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.7.3 -> 1.7.4
Date: Thu, 22 Apr 2021 10:05:46 +0000
Message-ID: <120185.c824711027@nixpkgs.nixlore.dev>
In-Reply-To: <120185@nixpkgs.nixlore.dev>
References: <120185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120185#issuecomment-824711027
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120185` at 890bc87e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fluent-bit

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

Result of `nixpkgs-review pr 120185` at 890bc87e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fluent-bit

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/fluent-bit/default.nix:16:45:
```
   |
16 |   patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];
   |                                             ^
```
