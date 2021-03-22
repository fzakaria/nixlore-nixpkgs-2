From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium: 0.45.10 -> 0.46.5
Date: Mon, 22 Mar 2021 19:54:26 +0000
Message-ID: <117256.c804351003@nixpkgs.nixlore.dev>
In-Reply-To: <117256@nixpkgs.nixlore.dev>
References: <117256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117256#issuecomment-804351003
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117256` at 5bf0e5ca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- trilium-desktop
- trilium-server

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/trilium/default.nix:60:5:
```
   |
60 |     installPhase = ''
   |     ^
```
