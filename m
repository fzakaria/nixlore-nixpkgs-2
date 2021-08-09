From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.22 -> 3.23
Date: Mon, 09 Aug 2021 14:41:00 +0000
Message-ID: <133216.c895281681@nixpkgs.nixlore.dev>
In-Reply-To: <133216@nixpkgs.nixlore.dev>
References: <133216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133216#issuecomment-895281681
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133216` at 648f32da run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- direwolf <https://gist.github.com/bb026de5d42871d3ab5c266b0d9fe95a>

  10 packages skipped due to time constraints:

- calligra
- digikam
- kexi
- kstars
- libsForQt512.kreport
- libsForQt512.marble
- libsForQt514.kreport
- libsForQt514.marble
- qlandkartegt
- timedoctor

  11 packages built successfully:

- alfred
- foxtrotgps
- gpredict
- gpsd
- indi-full
- libsForQt5.kreport (libsForQt515.kreport ,plasma5Packages.kreport)
- libsForQt5.marble (libsForQt515.marble ,plasma5Packages.marble)
- merkaartor
- phd2
- viking
- zombietrackergps

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/gpsd/default.nix:46:5:
```
   |
46 |     ./sconstruct-env-fixes.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133216` at 648f32da run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- qlandkartegt

  1 package failed to build:

- direwolf <https://gist.github.com/2678631cd061851e25287d2d60d6047b>

  9 packages skipped due to time constraints:

- calligra
- digikam
- kexi
- kstars
- libsForQt512.kreport
- libsForQt512.marble
- libsForQt514.kreport
- libsForQt514.marble
- merkaartor

  10 packages built successfully:

- alfred
- foxtrotgps
- gpredict
- gpsd
- indi-full
- libsForQt5.kreport (libsForQt515.kreport ,plasma5Packages.kreport)
- libsForQt5.marble (libsForQt515.marble ,plasma5Packages.marble)
- phd2
- viking
- zombietrackergps

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
