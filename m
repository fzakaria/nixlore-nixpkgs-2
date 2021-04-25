From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.rider: fix internal dotnet runtime/SDK
Date: Sun, 25 Apr 2021 12:08:49 +0000
Message-ID: <120589.c826313761@nixpkgs.nixlore.dev>
In-Reply-To: <120589@nixpkgs.nixlore.dev>
References: <120589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120589#issuecomment-826313761
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120589` at 92b42b47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jetbrains.rider <https://gist.github.com/fca794acd945ac4fcc69572778cd5174>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120589` at 92b42b47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jetbrains.rider

  3 suggestions:

- warning: unused-argument

Unused argument: `ncurses5`.
Near pkgs/applications/editors/jetbrains/default.nix:2:39:
```
  |
2 | , jdk, cmake, libxml2, zlib, python3, ncurses5
  |                                       ^
```
- warning: unused-argument

Unused argument: `libxml2`.
Near pkgs/applications/editors/jetbrains/default.nix:2:15:
```
  |
2 | , jdk, cmake, libxml2, zlib, python3, ncurses5
  |               ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/editors/jetbrains/default.nix:5:3:
```
  |
5 | , glib
  |   ^
```
