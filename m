From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Watir2
Date: Tue, 09 Mar 2021 10:20:42 +0000
Message-ID: <115501.c793672919@nixpkgs.nixlore.dev>
In-Reply-To: <115501@nixpkgs.nixlore.dev>
References: <115501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115501#issuecomment-793672919
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115501` at 5ad508c2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- watir <https://gist.github.com/eead1d38a056a56f0a8df0f543fe197c>

  1 suggestion:

- warning: unused-argument

Unused argument: `bundlerUpdateScript`.
Near pkgs/applications/misc/watir/default.nix:1:20:
```
  |
1 | { lib, bundlerEnv, bundlerUpdateScript }:
  |                    ^
```
--------

Result of `nixpkgs-review pr 115501` at 5ad508c2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- watir <https://gist.github.com/4a9c69f6302c532dc74396165bca8386>

  1 suggestion:

- warning: unused-argument

Unused argument: `bundlerUpdateScript`.
Near pkgs/applications/misc/watir/default.nix:1:20:
```
  |
1 | { lib, bundlerEnv, bundlerUpdateScript }:
  |                    ^
```
