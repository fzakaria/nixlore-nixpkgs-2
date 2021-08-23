From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emuflight-configurator: 0.3.6 -> 0.4.0
Date: Mon, 23 Aug 2021 22:26:19 +0000
Message-ID: <135133.c904176389@nixpkgs.nixlore.dev>
In-Reply-To: <135133@nixpkgs.nixlore.dev>
References: <135133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135133#issuecomment-904176389
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135133` at 0fb51f3b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- emuflight-configurator

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/robotics/emuflight-configurator/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
