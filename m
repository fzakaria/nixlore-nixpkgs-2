From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capture: use ffmpeg instead of ffmpeg_3
Date: Tue, 18 May 2021 11:11:37 +0000
Message-ID: <123491.c843079514@nixpkgs.nixlore.dev>
In-Reply-To: <123491@nixpkgs.nixlore.dev>
References: <123491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123491#issuecomment-843079514
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123491` at 36f7a012 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- capture
- tests.trivial

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/capture/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
