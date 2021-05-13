From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Postman: 7.36.1 -> 8.4.0, add libdrm and mesa which were missing (according #111382)
Date: Thu, 13 May 2021 15:58:52 +0000
Message-ID: <122845.c840657903@nixpkgs.nixlore.dev>
In-Reply-To: <122845@nixpkgs.nixlore.dev>
References: <122845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122845#issuecomment-840657903
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122845` at 72548d64 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postman

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/web/postman/default.nix:70:3:
```
   |
70 |   installPhase = ''
   |   ^
```
