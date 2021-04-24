From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: refactor
Date: Sat, 24 Apr 2021 12:15:32 +0000
Message-ID: <120516.c826084135@nixpkgs.nixlore.dev>
In-Reply-To: <120516@nixpkgs.nixlore.dev>
References: <120516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120516#issuecomment-826084135
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120516` at b81b6747 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gimx
- gimx-afterglow

--------

Result of `nixpkgs-review pr 120516` at b81b6747 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gimx
- gimx-afterglow

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/gimx/default.nix:30:15:
```
   |
30 |   patches = [ ./env.patch ];
   |               ^
```
