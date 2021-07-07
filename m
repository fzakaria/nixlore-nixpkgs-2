From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pep8-naming: fix tests
Date: Wed, 07 Jul 2021 00:22:28 +0000
Message-ID: <129486.c875170716@nixpkgs.nixlore.dev>
In-Reply-To: <129486@nixpkgs.nixlore.dev>
References: <129486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129486#issuecomment-875170716
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129486` at b6c428d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- prospector <https://gist.github.com/844b213ce720a4462e6c392de8b68e6d>

  9 packages built successfully:

- python38Packages.certbot-dns-cloudflare
- python38Packages.cloudflare
- python38Packages.jsonlines
- python38Packages.pep8-naming
- python39Packages.certbot-dns-cloudflare
- python39Packages.cloudflare
- python39Packages.jsonlines
- python39Packages.pep8-naming
- qmk

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pep8-naming/default.nix:5:3:
```
  |
5 | , pythonOlder
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129486` at d8dc2f15 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- prospector <https://gist.github.com/f9fe4d98b5eeb26e057e3486a1bfd025>

  10 packages built successfully:

- certbot-full
- python38Packages.certbot-dns-cloudflare
- python38Packages.cloudflare
- python38Packages.jsonlines
- python38Packages.pep8-naming
- python39Packages.certbot-dns-cloudflare
- python39Packages.cloudflare
- python39Packages.jsonlines
- python39Packages.pep8-naming
- qmk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
