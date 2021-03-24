From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytrainer: 2.0.1 -> 2.0.2
Date: Wed, 24 Mar 2021 19:39:34 +0000
Message-ID: <117500.c806113208@nixpkgs.nixlore.dev>
In-Reply-To: <117500@nixpkgs.nixlore.dev>
References: <117500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117500#issuecomment-806113208
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117500` at 0b575619 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pytrainer <https://gist.github.com/f26eaccac27354e92a9cb93cb1916f19>

  1 suggestion:

- warning: unused-argument

Unused argument: `gnome3`.
Near pkgs/applications/misc/pytrainer/default.nix:5:3:
```
  |
5 | , gnome3
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117500` at 0b575619 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pytrainer

  1 suggestion:

- warning: unused-argument

Unused argument: `gnome3`.
Near pkgs/applications/misc/pytrainer/default.nix:5:3:
```
  |
5 | , gnome3
  |   ^
```
