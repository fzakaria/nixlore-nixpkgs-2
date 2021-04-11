From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 3.1.3.925 -> 3.1.5.1105
Date: Sun, 11 Apr 2021 15:21:55 +0000
Message-ID: <119151.c817325058@nixpkgs.nixlore.dev>
In-Reply-To: <119151@nixpkgs.nixlore.dev>
References: <119151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119151#issuecomment-817325058
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119151` at caf96de6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- aws-workspaces

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/remote/aws-workspaces/default.nix:48:3:
```
   |
48 |   installPhase = ''
   |   ^
```
