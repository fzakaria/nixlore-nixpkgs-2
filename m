From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nats-python: init at 0.8.0, python3Packages.asyncio-nats-client: init at 0.11.4
Date: Mon, 05 Apr 2021 11:48:11 +0000
Message-ID: <118584.c813355284@nixpkgs.nixlore.dev>
In-Reply-To: <118584@nixpkgs.nixlore.dev>
References: <118584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118584#issuecomment-813355284
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118584` at ed4758fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.asyncio-nats-client
- python38Packages.nats-python
- python39Packages.asyncio-nats-client
- python39Packages.nats-python

  2 suggestions:

- warning: unused-argument

Unused argument: `msgpack`.
Near pkgs/development/python-modules/nats-python/default.nix:5:3:
```
  |
5 | , msgpack
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/nats-python/default.nix:28:5:
```
   |
28 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 118584` at 4cdb34f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.asyncio-nats-client <https://gist.github.com/7cfac4557905f36a8308e31ad28ac038>

  3 packages built successfully:

- python38Packages.asyncio-nats-client
- python38Packages.nats-python
- python39Packages.nats-python

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
