From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge, yabridgectl: 3.0.2 -> 3.1.0
Date: Sat, 17 Apr 2021 16:46:40 +0000
Message-ID: <119718.c821851995@nixpkgs.nixlore.dev>
In-Reply-To: <119718@nixpkgs.nixlore.dev>
References: <119718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119718#issuecomment-821851995
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119718` at 2814a535 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- yabridge
- yabridgectl

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/audio/yabridge/default.nix:112:3:
```
    |
112 |   installPhase = ''
    |   ^
```
