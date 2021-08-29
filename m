From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: init at 1.1.0
Date: Sun, 29 Aug 2021 12:32:30 +0000
Message-ID: <136096.c907784211@nixpkgs.nixlore.dev>
In-Reply-To: <136096@nixpkgs.nixlore.dev>
References: <136096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136096#issuecomment-907784211
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136096` at 313e62b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- akku

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/akku/default.nix:13:5:
```
   |
13 |     (substituteAll {
   |     ^
```
