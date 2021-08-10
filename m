From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.drumstick: 2.2.1 -> 2.3.1
Date: Tue, 10 Aug 2021 18:58:13 +0000
Message-ID: <133316.c896236972@nixpkgs.nixlore.dev>
In-Reply-To: <133316@nixpkgs.nixlore.dev>
References: <133316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133316#issuecomment-896236972
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133316` at ead9fb43 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt512.minuet <https://gist.github.com/a481c91897ac8c8e34d7d9d74d6b2a11>
- libsForQt514.minuet <https://gist.github.com/d049d3236cbbb7527f4623673e9ec4fe>

  6 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- vmpk

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/drumstick/default.nix:16:5:
```
   |
16 |     ./drumstick-plugins.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/drumstick/default.nix:38:5:
```
   |
38 |     maintainers = [];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133316` at ead9fb43 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt512.minuet <https://gist.github.com/de1950caf65fe87b52020c2db06cb2f3>
- libsForQt514.minuet <https://gist.github.com/9ad17a43439b396df85a14426b1a1542>

  6 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- vmpk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
