From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 2.0.26 -> 2.0.27
Date: Mon, 08 Mar 2021 19:52:21 +0000
Message-ID: <115447.c793029310@nixpkgs.nixlore.dev>
In-Reply-To: <115447@nixpkgs.nixlore.dev>
References: <115447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115447#issuecomment-793029310
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115447` at 84d931e7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- buildah
- conmon <https://gist.github.com/b365796ad4c0d792fb550b89f6b30a0a>
- cri-o
- podman

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/conmon/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115447` at 84d931e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- buildah
- conmon <https://gist.github.com/51d9ddb9f9f2046c515a0eaec702a050>
- cri-o
- podman

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/conmon/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
