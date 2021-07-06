From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Tue, 06 Jul 2021 00:31:51 +0000
Message-ID: <129347.c874381489@nixpkgs.nixlore.dev>
In-Reply-To: <129347@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#issuecomment-874381489
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129347` at d639b512 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elvis-erlang

  2 suggestions:

- warning: unused-argument

Unused argument: `gnused`.
Near pkgs/development/beam-modules/elvis-erlang/default.nix:2:69:
```
  |
2 | , buildRebar3, writeScript, common-updater-scripts, coreutils, git, gnused
  |                                                                     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/beam-modules/rebar3-release.nix:44:5:
```
   |
44 |     name = "${name}-${version}";
   |     ^
```
Near pkgs/development/beam-modules/rebar3-release.nix:45:12:
```
   |
45 |     inherit version;
   |            ^
```
