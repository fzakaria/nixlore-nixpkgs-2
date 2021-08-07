From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: 2020-08-04 -> 2021-07-26 unbreak
Date: Sat, 07 Aug 2021 01:59:49 +0000
Message-ID: <132950.c894589334@nixpkgs.nixlore.dev>
In-Reply-To: <132950@nixpkgs.nixlore.dev>
References: <132950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132950#issuecomment-894589334
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132950` at fb9801b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.kmsxx <https://gist.github.com/4b050db4a230ba09b054cf877fe6ca8f>
- python39Packages.kmsxx <https://gist.github.com/8c2612f96afbe2b267e21df982892498>

  1 package built successfully:

- kmsxx

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/kmsxx/default.nix:39:5:
```
   |
39 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132950` at fb9801b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.kmsxx <https://gist.github.com/6f6b6868f4f5722e3def37612fe9a41a>
- python39Packages.kmsxx <https://gist.github.com/473134149460bbc2d29792ea250422d4>

  1 package built successfully:

- kmsxx

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
