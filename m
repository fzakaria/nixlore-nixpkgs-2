From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes-rs: init at 1.4.4
Date: Wed, 25 Aug 2021 05:37:43 +0000
Message-ID: <135615.c905198528@nixpkgs.nixlore.dev>
In-Reply-To: <135615@nixpkgs.nixlore.dev>
References: <135615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135615#issuecomment-905198528
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135615` at 2b8d8e5e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pipes-rs

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/screensavers/pipes-rs/default.nix:3:3:
```
  |
3 |   name = "pipes-rs";
  |   ^
```
Near pkgs/misc/screensavers/pipes-rs/default.nix:4:3:
```
  |
4 |   version = "1.4.4";
  |   ^
```
--------

Result of `nixpkgs-review pr 135615` at d0efcde7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pipes-rs <https://gist.github.com/e8028ca3bd8f41bb60cd524a98a2159e>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
