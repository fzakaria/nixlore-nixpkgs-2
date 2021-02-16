From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: 4.9.2 -> 4.9.3
Date: Tue, 16 Feb 2021 22:43:02 +0000
Message-ID: <113344.c780165105@nixpkgs.nixlore.dev>
In-Reply-To: <113344@nixpkgs.nixlore.dev>
References: <113344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113344#issuecomment-780165105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113344` at b8b8bf8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- filebot <https://gist.github.com/538af29bb0a560780f21a85a8d6aa22b>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/filebot/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
