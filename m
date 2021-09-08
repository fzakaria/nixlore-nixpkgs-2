From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 8.1.2 -> 8.1.3
Date: Wed, 08 Sep 2021 17:48:55 +0000
Message-ID: <137111.c915444528@nixpkgs.nixlore.dev>
In-Reply-To: <137111@nixpkgs.nixlore.dev>
References: <137111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137111#issuecomment-915444528
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137111` at 427403fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- grafana <https://gist.github.com/116d4111d9ff1e1975caef6879b66c8c>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/grafana/default.nix:70:5:
```
   |
70 |     license = licenses.agpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137111` at 427403fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grafana

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/grafana/default.nix:70:5:
```
   |
70 |     license = licenses.agpl3;
   |     ^
```
