From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaxg: use ffmpeg instead of ffmpeg_3
Date: Tue, 18 May 2021 09:46:40 +0000
Message-ID: <123474.c843024438@nixpkgs.nixlore.dev>
In-Reply-To: <123474@nixpkgs.nixlore.dev>
References: <123474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123474#issuecomment-843024438
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123474` at d496275b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tests.trivial
- yaxg

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/graphics/yaxg/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
