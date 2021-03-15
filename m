From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MIDIVisualizer: 6.2 -> 6.3
Date: Mon, 15 Mar 2021 09:16:55 +0000
Message-ID: <116389.c799254655@nixpkgs.nixlore.dev>
In-Reply-To: <116389@nixpkgs.nixlore.dev>
References: <116389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116389#issuecomment-799254655
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116389` at f4e60e1c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- MIDIVisualizer <https://gist.github.com/18d53cb5c92c9a298faa9eeff4ef9c49>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/midi-visualizer/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
