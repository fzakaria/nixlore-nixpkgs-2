From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 3.1.4 -> 3.2.0
Date: Mon, 26 Jul 2021 08:52:31 +0000
Message-ID: <131533.c886509218@nixpkgs.nixlore.dev>
In-Reply-To: <131533@nixpkgs.nixlore.dev>
References: <131533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131533#issuecomment-886509218
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131533` at 17d25b42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libcouchbase
- php74Extensions.couchbase
- php80Extensions.couchbase

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcouchbase/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 131533` at 17d25b42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libcouchbase
