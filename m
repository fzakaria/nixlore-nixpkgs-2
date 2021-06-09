From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfang: init at 2.5
Date: Wed, 09 Jun 2021 17:23:17 +0000
Message-ID: <126371.c857886848@nixpkgs.nixlore.dev>
In-Reply-To: <126371@nixpkgs.nixlore.dev>
References: <126371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126371#issuecomment-857886848
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126371` at c9b82f3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- redfang

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/redfang/default.nix:15:15:
```
   |
15 |   patches = [ ./makefile-install.diff ];
   |               ^
```
