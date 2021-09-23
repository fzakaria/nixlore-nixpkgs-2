From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes: fix build, refactor
Date: Thu, 23 Sep 2021 20:49:25 +0000
Message-ID: <139224.c926142922@nixpkgs.nixlore.dev>
In-Reply-To: <139224@nixpkgs.nixlore.dev>
References: <139224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139224#issuecomment-926142922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139224` at c9dcfe33 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/46feb78b3b2e32088d01b8aa7fbad2b9>
- python39Packages.rl-coach <https://gist.github.com/72124fbfcd7842446bd730506d16886d>

  4 packages built successfully:

- python38Packages.kubernetes
- python38Packages.openshift
- python39Packages.kubernetes
- python39Packages.openshift

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139224` at c9dcfe33 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- python38Packages.rl-coach
- python39Packages.rl-coach

  4 packages built successfully:

- python38Packages.kubernetes
- python38Packages.openshift
- python39Packages.kubernetes
- python39Packages.openshift
