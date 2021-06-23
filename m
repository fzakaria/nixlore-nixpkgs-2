From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] twemoji-color-font: 13.0.1 -> 13.1.0
Date: Wed, 23 Jun 2021 04:26:11 +0000
Message-ID: <127803.c866511781@nixpkgs.nixlore.dev>
In-Reply-To: <127803@nixpkgs.nixlore.dev>
References: <127803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127803#issuecomment-866511781
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127803` at fd334c52 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ripcord
- twemoji-color-font

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/twemoji-color-font/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
