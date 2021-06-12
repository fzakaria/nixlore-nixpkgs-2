From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.minidump: 0.0.17 -> 0.0.18
Date: Sat, 12 Jun 2021 23:34:56 +0000
Message-ID: <126708.c860126170@nixpkgs.nixlore.dev>
In-Reply-To: <126708@nixpkgs.nixlore.dev>
References: <126708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126708#issuecomment-860126170
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126708` at d6cd94b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.angr <https://gist.github.com/4a9305b884301b22ac2f44f8e0010542>
- python38Packages.angrop <https://gist.github.com/8df975bbf020d281364a8574b3244c82>
- python38Packages.cle <https://gist.github.com/afbf3cbbd40aebc53b2bf7dac6b6d0d1>
- python39Packages.angr <https://gist.github.com/5bf75be8dbd67e80f4bf3cfc9ed79369>
- python39Packages.angrop <https://gist.github.com/1cfa8d0582750ab514efb1c1c6382ebb>
- python39Packages.cle <https://gist.github.com/ebe638ca0101fddb463579f6f164fd3a>

  6 packages built successfully:

- python38Packages.lsassy
- python38Packages.minidump
- python38Packages.pypykatz
- python39Packages.lsassy
- python39Packages.minidump
- python39Packages.pypykatz

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
