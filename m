From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,}fprint: version bumps
Date: Wed, 28 Jul 2021 10:05:26 +0000
Message-ID: <131762.c888182314@nixpkgs.nixlore.dev>
In-Reply-To: <131762@nixpkgs.nixlore.dev>
References: <131762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131762#issuecomment-888182314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131762` at 0a002b6b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- fprintd-tod <https://gist.github.com/55fcbce996a9d7c7006d61590164820f>
- libfprint-2-tod1-goodix <https://gist.github.com/2fc9c36bfc8923ebb37e6863d0ce3d19>

  4 packages built successfully:

- fprintd
- libfprint
- libfprint-2-tod1-vfs0090
- libfprint-tod

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131762` at 0a002b6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fprintd-tod <https://gist.github.com/1d6248fd56d5354cd52e79609f7000fa>

  5 packages built successfully:

- fprintd
- libfprint
- libfprint-2-tod1-goodix
- libfprint-2-tod1-vfs0090
- libfprint-tod

  2 suggestions:

- warning: unused-argument

Unused argument: `cairo`.
Near pkgs/tools/security/fprintd/default.nix:9:3:
```
  |
9 | , cairo
  |   ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/libraries/libfprint/default.nix:12:3:
```
   |
12 | , coreutils
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
