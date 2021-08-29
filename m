From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantik: 1.2.5 -> 1.2.7
Date: Sun, 29 Aug 2021 05:13:59 +0000
Message-ID: <135982.c907730865@nixpkgs.nixlore.dev>
In-Reply-To: <135982@nixpkgs.nixlore.dev>
References: <135982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135982#issuecomment-907730865
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135982` at 778b89ac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- semantik

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/office/semantik/default.nix:36:15:
```
   |
36 |   patches = [ ./qt5.patch ];
   |               ^
```
