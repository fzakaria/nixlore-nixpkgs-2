From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tty-solitaire: 1.3.0 -> 1.3.1
Date: Tue, 14 Sep 2021 06:52:23 +0000
Message-ID: <137696.c918862115@nixpkgs.nixlore.dev>
In-Reply-To: <137696@nixpkgs.nixlore.dev>
References: <137696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137696#issuecomment-918862115
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137696` at 4b7e41b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tty-solitaire

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/tty-solitaire/default.nix:16:3:
```
   |
16 |   patchPhase = "sed -i -e '/^CFLAGS *?= *-g *$/d' Makefile";
   |   ^
```
