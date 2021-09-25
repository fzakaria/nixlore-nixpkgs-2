From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sat, 25 Sep 2021 20:30:09 +0000
Message-ID: <139472.c927179065@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-927179065
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139472` at 64eb9d96 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- signald

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/applications/networking/instant-messengers/signald/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchgit, fetchFromGitLab, jre_headless, coreutils, gradle_6, git, perl
  |                          ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/signald/default.nix:51:15:
```
   |
51 |   patches = [ ./gradle-plugin.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 139472` at 64eb9d96 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- signald <https://gist.github.com/ad4626a8904e137d6dca0c000500e7e4>

  1 package built successfully:

- nixos-install-tools

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/signald/default.nix:51:15:
```
   |
51 |   patches = [ ./gradle-plugin.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/applications/networking/instant-messengers/signald/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchgit, fetchFromGitLab, jre_headless, coreutils, gradle_6, git, perl
  |                          ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
