From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: 2.3.1 -> 2.3.2
Date: Tue, 17 Aug 2021 10:02:02 +0000
Message-ID: <134378.c900162018@nixpkgs.nixlore.dev>
In-Reply-To: <134378@nixpkgs.nixlore.dev>
References: <134378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134378#issuecomment-900162018
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134378` at 8326e90d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.binwalk-full <https://gist.github.com/d656cca5ec302ef9a3495f485dfade1c>
- python39Packages.binwalk-full <https://gist.github.com/fca43323a05f6a698604e655dd165071>

  2 packages built successfully:

- binwalk (python39Packages.binwalk)
- python38Packages.binwalk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
