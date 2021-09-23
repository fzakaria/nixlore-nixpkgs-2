From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.priority: remove patch
Date: Thu, 23 Sep 2021 20:45:58 +0000
Message-ID: <139217.c926141038@nixpkgs.nixlore.dev>
In-Reply-To: <139217@nixpkgs.nixlore.dev>
References: <139217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139217#issuecomment-926141038
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139217` at f599141c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.aioh2 <https://gist.github.com/4e49136fee23b9d1d8c4776fa9bfe93d>
- python39Packages.aioh2 <https://gist.github.com/615b8ad26bfc13b87742b7ca0f20d1b9>

  4 packages built successfully:

- python38Packages.hypercorn
- python38Packages.priority
- python39Packages.hypercorn
- python39Packages.priority

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139217` at f599141c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.aioh2 <https://gist.github.com/ae4c89ed8007ff5efe28586ac4ef6ec1>
- python39Packages.aioh2 <https://gist.github.com/faf5ef0cdbfb8c1d34ab376f8438beeb>

  4 packages built successfully:

- python38Packages.hypercorn
- python38Packages.priority
- python39Packages.hypercorn
- python39Packages.priority

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
