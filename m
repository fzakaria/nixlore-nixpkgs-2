From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osl: 1.10.9 -> 1.11.14.2
Date: Sun, 04 Jul 2021 17:14:23 +0000
Message-ID: <129248.c873627984@nixpkgs.nixlore.dev>
In-Reply-To: <129248@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248#issuecomment-873627984
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129248` at 35dc0faa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- blender

  5 packages built successfully:

- appleseed
- opencolorio
- openimageio2
- osl
- seexpr

--------

Result of `nixpkgs-review pr 129248` at a2c2da2f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- appleseed <https://gist.github.com/a0e0003c093c4785275691cdc89aa07c>
- seexpr <https://gist.github.com/2b44c4d8f10b2a60d036b65a17717223>

  3 packages built successfully:

- opencolorio
- openimageio2
- osl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
