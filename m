From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: enable check by default
Date: Wed, 25 Aug 2021 05:57:00 +0000
Message-ID: <135610.c905205635@nixpkgs.nixlore.dev>
In-Reply-To: <135610@nixpkgs.nixlore.dev>
References: <135610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135610#issuecomment-905205635
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135610` at 131f5c3b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.matklad.rust-analyzer

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/rust/rust-analyzer/default.nix:20:5:
```
   |
20 |     ./ignore-git-and-rustfmt-tests.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 135610` at 4b8c7989 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.matklad.rust-analyzer
