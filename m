From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MIDIVisualizer: 6.3 -> 6.4
Date: Wed, 14 Apr 2021 22:01:05 +0000
Message-ID: <119462.c819876220@nixpkgs.nixlore.dev>
In-Reply-To: <119462@nixpkgs.nixlore.dev>
References: <119462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119462#issuecomment-819876220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119462` at 00da8a02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- MIDIVisualizer

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/midi-visualizer/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
