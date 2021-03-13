From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitter-color-emoji: 13.0.1 -> 13.0.2
Date: Sat, 13 Mar 2021 11:28:43 +0000
Message-ID: <116172.c798197025@nixpkgs.nixlore.dev>
In-Reply-To: <116172@nixpkgs.nixlore.dev>
References: <116172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116172#issuecomment-798197025
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116172` at 531dd0f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- twitter-color-emoji <https://gist.github.com/306b14d3a22e519e2cff44eae2fde2ef>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/twitter-color-emoji/default.nix:90:3:
```
   |
90 |   installPhase = ''
   |   ^
```
