From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] shattered-pixel-dungeon: add some mods/forks
Date: Sun, 22 Oct 2023 21:25:45 +0000
Message-ID: <254749.c1774203121@nixpkgs.nixlore.dev>
In-Reply-To: <254749@nixpkgs.nixlore.dev>
References: <254749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254749#issuecomment-1774203121
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building on aarch64-linux but saw this error
```
error: hash mismatch in fixed-output derivation '/nix/store/m3wdrzxzmlvc4fq90ivl64w7aampaz2p-shorter-pixel-dungeon-deps-1.2.0.drv':
         specified: sha256-i4k5tdo07E1NJwywroaGvRjZ+/xrDp6ra+GTYwTB7uk=
            got:    sha256-QfAV6LYD6S/8ptaqqKSDtOe4kStwp6LJp8WVc3sH8yc=
error: 1 dependencies of derivation '/nix/store/pgbfs38k6rhsj7wgkwmp83aqk6xkjjn6-shorter-pixel-dungeon-1.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7grxmq10ynp5l0an503s4bj5cczmck38-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/254749

1 package failed to build:
shorter-pixel-dungeon
``` 

when running `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 254749"`
