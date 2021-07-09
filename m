From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: 1.5.19-9e79d1da -> 1.6.0-02e625d8
Date: Fri, 09 Jul 2021 08:07:00 +0000
Message-ID: <129665.c876999732@nixpkgs.nixlore.dev>
In-Reply-To: <129665@nixpkgs.nixlore.dev>
References: <129665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129665#issuecomment-876999732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129665` at b2aedd0f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hubstaff

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/hubstaff/default.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
