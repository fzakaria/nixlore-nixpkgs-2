From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: 2020-12-14 -> 2021-04-27
Date: Wed, 19 May 2021 08:17:56 +0000
Message-ID: <123643.c843863689@nixpkgs.nixlore.dev>
In-Reply-To: <123643@nixpkgs.nixlore.dev>
References: <123643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123643#issuecomment-843863689
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123643` at 2a2bb37c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- solanum <https://gist.github.com/f90717dad444cddd6c467938230f2abd>

  1 package built successfully:

- tests.trivial

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/irc/solanum/default.nix:24:5:
```
   |
24 |     ./dont-create-logdir.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123643` at 2a2bb37c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- solanum
