From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whipper: 0.9.1.dev7 -> 0.10.0
Date: Mon, 17 May 2021 17:38:06 +0000
Message-ID: <123387.c842508441@nixpkgs.nixlore.dev>
In-Reply-To: <123387@nixpkgs.nixlore.dev>
References: <123387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123387#issuecomment-842508441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123387` at 2256ad22 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tests.trivial
- whipper

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/audio/whipper/default.nix:33:5:
```
   |
33 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 123387` at 2256ad22 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- whipper

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/audio/whipper/default.nix:33:5:
```
   |
33 |     (substituteAll {
   |     ^
```
