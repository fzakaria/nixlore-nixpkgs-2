From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trackpy: unbreak
Date: Sat, 07 Aug 2021 21:43:30 +0000
Message-ID: <133052.c894709926@nixpkgs.nixlore.dev>
In-Reply-To: <133052@nixpkgs.nixlore.dev>
References: <133052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133052#issuecomment-894709926
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133052` at b5eb352a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.trackpy <https://gist.github.com/b9131d3206d65634e51bae30270e562a>
- python39Packages.trackpy <https://gist.github.com/332a44cac66f8ce1b181cda9b013572b>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133052` at b5eb352a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.trackpy
- python39Packages.trackpy
