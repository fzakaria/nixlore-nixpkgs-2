From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: buildFlags{,Array} -> ldflags, tags
Date: Sun, 08 Aug 2021 01:53:10 +0000
Message-ID: <133071.c894730356@nixpkgs.nixlore.dev>
In-Reply-To: <133071@nixpkgs.nixlore.dev>
References: <133071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133071#issuecomment-894730356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133071` at c18bbdeb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gitea

  5 packages built successfully:

- drone
- drone-oss
- gogs
- prometheus
- prometheus-postfix-exporter

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/prometheus/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/prometheus/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133071` at b2fe4752 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- drone
- drone-oss
- gogs
- prometheus
- prometheus-postfix-exporter

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/prometheus/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/prometheus/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
