From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigrok: fix c++ bindings
Date: Thu, 29 Jul 2021 21:16:36 +0000
Message-ID: <131998.c889465215@nixpkgs.nixlore.dev>
In-Reply-To: <131998@nixpkgs.nixlore.dev>
References: <131998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131998#issuecomment-889465215
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131998` at 6a9f8681 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- collectd
- collectd-data
- libsigrok
- libsigrok_0_3
- pulseview
- sigrok-cli

--------

Result of `nixpkgs-review pr 131998` at 62470c23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- collectd <https://gist.github.com/32d9f35f3a8558314e42704b7288a10c>
- collectd-data <https://gist.github.com/2b6dcc576edcf9f461edbca963ab165d>
- libsigrok_0_3 <https://gist.github.com/0770b462821e9a14b20155e5bcabcd48>

  3 packages built successfully:

- libsigrok
- pulseview
- sigrok-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
