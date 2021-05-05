From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deprecate deepspeech in favor of stt
Date: Wed, 05 May 2021 15:27:15 +0000
Message-ID: <121809.c832782326@nixpkgs.nixlore.dev>
In-Reply-To: <121809@nixpkgs.nixlore.dev>
References: <121809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121809#issuecomment-832782326
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121809` at 1aa16fdc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stt

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/audio/stt/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/tools/audio/stt/default.nix:28:16:
```
   |
28 |     homepage = https://github.com/coqui-ai/STT;
   |                ^
```
