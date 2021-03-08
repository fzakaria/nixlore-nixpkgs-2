From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.7.1 -> 1.7.2
Date: Mon, 08 Mar 2021 10:57:34 +0000
Message-ID: <115399.c792673175@nixpkgs.nixlore.dev>
In-Reply-To: <115399@nixpkgs.nixlore.dev>
References: <115399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115399#issuecomment-792673175
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115399` at a4e8fb87 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fluent-bit <https://gist.github.com/693a73b1cb27cca893c1046cf95c2ace>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/fluent-bit/default.nix:16:45:
```
   |
16 |   patches = lib.optionals stdenv.isDarwin [ ./fix-luajit-darwin.patch ];
   |                                             ^
```
