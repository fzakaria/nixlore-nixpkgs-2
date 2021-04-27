From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffms: 2.23 -> 2.40
Date: Tue, 27 Apr 2021 11:46:30 +0000
Message-ID: <120846.c827543553@nixpkgs.nixlore.dev>
In-Reply-To: <120846@nixpkgs.nixlore.dev>
References: <120846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120846#issuecomment-827543553
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120846` at e670d0d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- avxsynth

  1 package failed to build:

- aegisub <https://gist.github.com/d1be3a69666d19a241d9e9045e6f4f1f>

  2 packages built successfully:

- ffms
- siril

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ffms/default.nix:50:5:
```
   |
50 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120846` at e670d0d3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- avxsynth

  1 package built successfully:

- ffms
