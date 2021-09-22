From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: init at 2.0.0
Date: Wed, 22 Sep 2021 16:37:41 +0000
Message-ID: <138963.c925096723@nixpkgs.nixlore.dev>
In-Reply-To: <138963@nixpkgs.nixlore.dev>
References: <138963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138963#issuecomment-925096723
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138963` at 68b9ced2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown <https://gist.github.com/934951e87e9a19ea7a2d98db2d38f490>

  1 suggestion:

- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/tools/misc/sharedown/default.nix:11:3:
```
   |
11 | , writeText
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138963` at 9322345e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sharedown

  1 suggestion:

- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/tools/misc/sharedown/default.nix:11:3:
```
   |
11 | , writeText
   |   ^
```
