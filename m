From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] grafana: 7.5.9 -> 7.5.10
Date: Sun, 18 Jul 2021 12:29:27 +0000
Message-ID: <130536.c882049280@nixpkgs.nixlore.dev>
In-Reply-To: <130536@nixpkgs.nixlore.dev>
References: <130536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130536#issuecomment-882049280
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130536` at eaa8e654 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grafana

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'github.com/grafana/grafana-aws-sdk v0.3.0' doesn't match anything in file 'go.mod'
Near pkgs/servers/monitoring/grafana/default.nix:50:0:
```
   |
50 |     description = "Gorgeous metric viz, dashboards & editors for Graphite, InfluxDB & OpenTSDB";
   | ^
```
--------

Result of `nixpkgs-review pr 130536` at eaa8e654 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- grafana <https://gist.github.com/a2ef8044f7a15e05cd8bdc44876e5b40>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
