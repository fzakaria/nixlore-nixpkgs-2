From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beluga: 2020-03-11 -> 1.0
Date: Sat, 17 Apr 2021 03:46:02 +0000
Message-ID: <119682.c821760074@nixpkgs.nixlore.dev>
In-Reply-To: <119682@nixpkgs.nixlore.dev>
References: <119682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119682#issuecomment-821760074
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119682` at d2275796 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- beluga

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/science/logic/beluga/default.nix:24:3:
```
   |
24 |   checkPhase = "./TEST";
   |   ^
```
