From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 3.3.3 -> 3.3.5
Date: Thu, 25 Mar 2021 01:30:04 +0000
Message-ID: <117547.c806292242@nixpkgs.nixlore.dev>
In-Reply-To: <117547@nixpkgs.nixlore.dev>
References: <117547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117547#issuecomment-806292242
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117547` at 42b37d87 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bitwig-studio (bitwig-studio3)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
