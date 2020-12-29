From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: build with TLS support
Date: Tue, 29 Dec 2020 14:00:34 +0000
Message-ID: <107860.c752084728@nixpkgs.nixlore.dev>
In-Reply-To: <107860@nixpkgs.nixlore.dev>
References: <107860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107860#issuecomment-752084728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107860` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python37Packages.pyres
- python38Packages.pyres
- python38Packages.python-redis-lock
- python39Packages.pyres
- python39Packages.python-redis-lock

  2 packages built:

- python37Packages.python-redis-lock
- redis

pyres fails with

redis.exceptions.ConnectionError: Error 8 connecting to localhost:6379. nodename nor servname provided, or not known.

which is a sandbox issue on darwin
