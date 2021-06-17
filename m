From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: support PipeWire
Date: Thu, 17 Jun 2021 12:33:16 +0000
Message-ID: <127052.c863199982@nixpkgs.nixlore.dev>
In-Reply-To: <127052@nixpkgs.nixlore.dev>
References: <127052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127052#issuecomment-863199982
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127052` at d4f9afbf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
