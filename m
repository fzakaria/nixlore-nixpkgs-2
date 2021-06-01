From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.drumstick: 2.2.0 -> 2.2.1
Date: Tue, 01 Jun 2021 19:48:34 +0000
Message-ID: <125274.c852401280@nixpkgs.nixlore.dev>
In-Reply-To: <125274@nixpkgs.nixlore.dev>
References: <125274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125274#issuecomment-852401280
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125274` at 0b2d60db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.minuet <https://gist.github.com/0855263647fc6bc7af6e4ae384f769d2>

  7 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- libsForQt514.minuet
- vmpk

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/drumstick/default.nix:16:5:
```
   |
16 |     ./drumstick-plugins.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125274` at 0b2d60db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.minuet <https://gist.github.com/23b7c2da99d1a970ecf69078d38fbb44>

  7 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- libsForQt514.minuet
- vmpk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
