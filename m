From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theharvester: 3.2.3 -> 4.0.0
Date: Tue, 06 Jul 2021 21:42:55 +0000
Message-ID: <129474.c875101813@nixpkgs.nixlore.dev>
In-Reply-To: <129474@nixpkgs.nixlore.dev>
References: <129474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129474#issuecomment-875101813
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129474` at a36ab913 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dependency-injector <https://gist.github.com/67bd0fb8eba437bf807b0a749b818352>
- python39Packages.dependency-injector <https://gist.github.com/52fdfce9a958d3d6a94b4a2feb15996c>

  12 packages built successfully:

- dyndnsc
- python38Packages.fastapi
- python38Packages.graphene
- python38Packages.json-logging
- python38Packages.slowapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.graphene
- python39Packages.json-logging
- python39Packages.slowapi
- python39Packages.starlette
- theharvester

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129474` at a36ab913 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- esphome <https://gist.github.com/8390d34a5fa57c26638cab5ece4ba09b>
- platformio <https://gist.github.com/ed58e5a44398ce08522377694cb1ae03>
- python38Packages.dependency-injector <https://gist.github.com/960fe3855f2dd117f44d39dbfb276a30>
- python39Packages.dependency-injector <https://gist.github.com/ef9ecaa95c3fa20e5fcd7f56a4b4b25b>

  12 packages built successfully:

- dyndnsc
- python38Packages.fastapi
- python38Packages.graphene
- python38Packages.json-logging
- python38Packages.slowapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.graphene
- python39Packages.json-logging
- python39Packages.slowapi
- python39Packages.starlette
- theharvester

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
