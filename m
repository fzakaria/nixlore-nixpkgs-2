From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jftui: 0.5.0 -> 0.5.1
Date: Tue, 11 May 2021 06:13:50 +0000
Message-ID: <122535.c837898050@nixpkgs.nixlore.dev>
In-Reply-To: <122535@nixpkgs.nixlore.dev>
References: <122535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122535#issuecomment-837898050
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122535` at 7881f7bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jftui

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/jftui/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
