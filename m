From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: 1.8.5 -> 1.8.6
Date: Fri, 09 Jul 2021 18:46:33 +0000
Message-ID: <129716.c877386888@nixpkgs.nixlore.dev>
In-Reply-To: <129716@nixpkgs.nixlore.dev>
References: <129716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129716#issuecomment-877386888
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129716` at a10ce2de run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
