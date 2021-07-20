From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergo: 4.0.12 -> 4.0.13
Date: Tue, 20 Jul 2021 05:07:01 +0000
Message-ID: <130695.c883057077@nixpkgs.nixlore.dev>
In-Reply-To: <130695@nixpkgs.nixlore.dev>
References: <130695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130695#issuecomment-883057077
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130695` at 6666d6ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ergo

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/ergo/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
