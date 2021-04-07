From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 3.3.6 -> 3.3.7
Date: Wed, 07 Apr 2021 16:59:41 +0000
Message-ID: <118738.c815073187@nixpkgs.nixlore.dev>
In-Reply-To: <118738@nixpkgs.nixlore.dev>
References: <118738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118738#issuecomment-815073187
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118738` at 8a5bae4e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
