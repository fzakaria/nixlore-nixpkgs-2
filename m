From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: drop blanket -Werror (fix gcc-11 build)
Date: Fri, 24 Sep 2021 22:01:12 +0000
Message-ID: <139350.c926941963@nixpkgs.nixlore.dev>
In-Reply-To: <139350@nixpkgs.nixlore.dev>
References: <139350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139350#issuecomment-926941963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139350` at 0322f7b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- binwalk (python39Packages.binwalk)
- diffoscope
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk-full
- sasquatch

--------

Result of `nixpkgs-review pr 139350` at 0322f7b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.binwalk-full <https://gist.github.com/b687c8a232132c4640772a03328d327c>
- python39Packages.binwalk-full <https://gist.github.com/374bfed2ae73ad369077a98282eebe1e>

  3 packages built successfully:

- binwalk (python39Packages.binwalk)
- python38Packages.binwalk
- sasquatch

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
