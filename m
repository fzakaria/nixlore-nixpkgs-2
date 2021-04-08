From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_15: 1.15.10 -> 1.15.11
Date: Thu, 08 Apr 2021 08:55:43 +0000
Message-ID: <118788.c815584244@nixpkgs.nixlore.dev>
In-Reply-To: <118788@nixpkgs.nixlore.dev>
References: <118788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118788#issuecomment-815584244
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118788` at 004584d3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- coyim
- galene
- garble
- go_1_15
- grafana-loki
- ibus-engines.bamboo
- kuttl
- nncp
- nomad (nomad_1_0)
- oauth2_proxy
- prometheus
- step-ca
- trillian
- v2ray

--------

Result of `nixpkgs-review pr 118788` at 004584d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- step-ca <https://gist.github.com/4d58a602e49a834be1bb94b00a8495c5>

  13 packages built successfully:

- coyim
- galene
- garble
- go_1_15
- grafana-loki
- ibus-engines.bamboo
- kuttl
- nncp
- nomad (nomad_1_0)
- oauth2_proxy
- prometheus
- trillian
- v2ray

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
