From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix libudev handling in fhs-env
Date: Wed, 22 Sep 2021 20:08:58 +0000
Message-ID: <138969.c925291702@nixpkgs.nixlore.dev>
In-Reply-To: <138969@nixpkgs.nixlore.dev>
References: <138969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138969#issuecomment-925291702
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138969` at b804b059 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ledger-live-desktop

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/blockchains/ledger-live-desktop/default.nix:24:28:
```
   |
24 |     patches = patches ++ [ ./systemd.patch ];
   |                            ^
```
