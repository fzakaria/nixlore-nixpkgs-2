From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: 1.8.4 -> 1.8.5
Date: Sun, 04 Apr 2021 17:24:26 +0000
Message-ID: <118473.c813068862@nixpkgs.nixlore.dev>
In-Reply-To: <118473@nixpkgs.nixlore.dev>
References: <118473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118473#issuecomment-813068862
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118473` at fc175754 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- async-profiler

  1 suggestion:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/async-profiler/default.nix:25:3:
```
   |
25 |   fixupPhase = ''
   |   ^
```
