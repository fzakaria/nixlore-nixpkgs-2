From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charles: 4.6.1 -> 4.6.2
Date: Sat, 10 Jul 2021 23:27:05 +0000
Message-ID: <129863.c877716518@nixpkgs.nixlore.dev>
In-Reply-To: <129863@nixpkgs.nixlore.dev>
References: <129863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129863#issuecomment-877716518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129863` at ace3cd9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- charles (charles4)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/charles/default.nix:34:7:
```
   |
34 |       installPhase = ''
   |       ^
```
