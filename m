From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatter: 0.3.2 -> 0.4.0
Date: Tue, 20 Jul 2021 06:44:55 +0000
Message-ID: <130704.c883130787@nixpkgs.nixlore.dev>
In-Reply-To: <130704@nixpkgs.nixlore.dev>
References: <130704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130704#issuecomment-883130787
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130704` at c8557d11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- formatter

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/formatter/default.nix:34:5:
```
   |
34 |     (substituteAll {
   |     ^
```
