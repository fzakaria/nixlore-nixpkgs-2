From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Yarn fetcher
Date: Fri, 17 Sep 2021 13:28:39 +0000
Message-ID: <138233.c921797835@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233#issuecomment-921797835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138233` at 85e36f35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- plausible <https://gist.github.com/bba2c63f9a25064ad53fd263f39c762e>

  6 suggestions:

- warning: unused-argument

Unused argument: `moreutils`.
Near pkgs/servers/web-apps/plausible/default.nix:13:3:
```
   |
13 | , moreutils
   |   ^
```
- warning: unused-argument

Unused argument: `glibcLocales`.
Near pkgs/servers/web-apps/plausible/default.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/web-apps/plausible/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `jq`.
Near pkgs/servers/web-apps/plausible/default.nix:12:3:
```
   |
12 | , jq
   |   ^
```
- warning: unused-argument

Unused argument: `cacert`.
Near pkgs/servers/web-apps/plausible/default.nix:6:3:
```
  |
6 | , cacert
  |   ^
```
- warning: unused-argument

Unused argument: `mkYarnModules`.
Near pkgs/servers/web-apps/plausible/default.nix:7:3:
```
  |
7 | , mkYarnModules
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138233` at 85e36f35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- plausible <https://gist.github.com/f832f7ed81da3fe6f98a4ccd0d57adee>

  6 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/web-apps/plausible/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `cacert`.
Near pkgs/servers/web-apps/plausible/default.nix:6:3:
```
  |
6 | , cacert
  |   ^
```
- warning: unused-argument

Unused argument: `mkYarnModules`.
Near pkgs/servers/web-apps/plausible/default.nix:7:3:
```
  |
7 | , mkYarnModules
  |   ^
```
- warning: unused-argument

Unused argument: `glibcLocales`.
Near pkgs/servers/web-apps/plausible/default.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
- warning: unused-argument

Unused argument: `jq`.
Near pkgs/servers/web-apps/plausible/default.nix:12:3:
```
   |
12 | , jq
   |   ^
```
- warning: unused-argument

Unused argument: `moreutils`.
Near pkgs/servers/web-apps/plausible/default.nix:13:3:
```
   |
13 | , moreutils
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
