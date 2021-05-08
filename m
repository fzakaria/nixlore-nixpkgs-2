From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: fix darwin build
Date: Sat, 08 May 2021 01:27:20 +0000
Message-ID: <122131.c834936178@nixpkgs.nixlore.dev>
In-Reply-To: <122131@nixpkgs.nixlore.dev>
References: <122131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122131#issuecomment-834936178
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122131` at 6856a1a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- async-profiler

  1 suggestion:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/async-profiler/default.nix:30:3:
```
   |
30 |   fixupPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122131` at 6856a1a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- async-profiler
