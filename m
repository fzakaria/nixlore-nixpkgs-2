From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xine-lib: unbreak
Date: Sat, 08 May 2021 03:25:59 +0000
Message-ID: <122148.c835043369@nixpkgs.nixlore.dev>
In-Reply-To: <122148@nixpkgs.nixlore.dev>
References: <122148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122148#issuecomment-835043369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122148` at f2b8da4e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- dvdstyler <https://gist.github.com/6c7359dfd2d805b343cd39cf140c8f8b>
- xine-ui <https://gist.github.com/3e3bd016162db85e366d9ffe40b02e15>

  4 packages built successfully:

- eaglemode
- quodlibet-xine
- quodlibet-xine-full
- xine-lib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122148` at f2b8da4e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vdrPlugins.xineliboutput

  2 packages failed to build:

- dvdstyler <https://gist.github.com/08dba3617d6e427d32f4394bd595f3eb>
- xine-ui <https://gist.github.com/3f78349a17959e0d625e7dcd415de520>

  4 packages built successfully:

- eaglemode
- quodlibet-xine
- quodlibet-xine-full
- xine-lib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
