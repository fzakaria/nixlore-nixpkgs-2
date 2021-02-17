From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octant: 0.16.0 -> 0.17.0
Date: Wed, 17 Feb 2021 08:56:59 +0000
Message-ID: <113379.c780406256@nixpkgs.nixlore.dev>
In-Reply-To: <113379@nixpkgs.nixlore.dev>
References: <113379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113379#issuecomment-780406256
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113379` at b488bfa9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- octant <https://gist.github.com/d4582ea3de5d9ad1a9ed3547302a6440>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/octant/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
