From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.69.0.77 -> 8.75.0.140
Date: Sun, 29 Aug 2021 05:08:11 +0000
Message-ID: <135980.c907730408@nixpkgs.nixlore.dev>
In-Reply-To: <135980@nixpkgs.nixlore.dev>
References: <135980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135980#issuecomment-907730408
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135980` at 041c3c0c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- skypeforlinux

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix:92:3:
```
   |
92 |   installPhase = ''
   |   ^
```
