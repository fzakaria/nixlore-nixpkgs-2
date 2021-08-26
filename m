From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: 1.7.14 -> 1.7.15
Date: Thu, 26 Aug 2021 08:14:29 +0000
Message-ID: <135736.c906194185@nixpkgs.nixlore.dev>
In-Reply-To: <135736@nixpkgs.nixlore.dev>
References: <135736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135736#issuecomment-906194185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135736` at d90ad10b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- domoticz <https://gist.github.com/8a55192f9b9a25c51c5ed3dc70e77df4>

  4 packages built successfully:

- cjson
- collectd
- collectd-data
- mosquitto

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135736` at d90ad10b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- collectd
- collectd-data

  1 package failed to build:

- domoticz <https://gist.github.com/8d2c6eb0a7aa53676188354606a94059>

  2 packages built successfully:

- cjson
- mosquitto

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
