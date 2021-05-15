From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libwebsockets: add and use 4.2.0 as default
Date: Sat, 15 May 2021 18:20:08 +0000
Message-ID: <123137.c841704164@nixpkgs.nixlore.dev>
In-Reply-To: <123137@nixpkgs.nixlore.dev>
References: <123137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123137#issuecomment-841704164
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123137` at 7d0eb78b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ttyd <https://gist.github.com/fbf9fa4259521bc8f337ce8c613d89c7>

  3 packages skipped due to time constraints:

- ardour
- collectd
- collectd-data

  8 packages built successfully:

- domoticz
- driftnet
- libwebsockets (libwebsockets_4_2)
- libwebsockets_3_1
- libwebsockets_3_2
- libwebsockets_4_0
- libwebsockets_4_1
- mosquitto

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123137` at 0891da9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libwebsockets_4_0
- libwebsockets_4_1

  2 packages failed to build:

- ardour <https://gist.github.com/0cc2b0281e7185533231a6473a9c101b>
- ttyd <https://gist.github.com/cb3adf34a06e5779c381181829ebde48>

  8 packages built successfully:

- collectd
- collectd-data
- domoticz
- driftnet
- libwebsockets (libwebsockets_4_2)
- libwebsockets_3_1
- libwebsockets_3_2
- mosquitto

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
