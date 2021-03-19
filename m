From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.68.0.100 -> 8.69.0.77
Date: Fri, 19 Mar 2021 23:16:00 +0000
Message-ID: <116984.c803185519@nixpkgs.nixlore.dev>
In-Reply-To: <116984@nixpkgs.nixlore.dev>
References: <116984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116984#issuecomment-803185519
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116984` at a15612d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- skypeforlinux <https://gist.github.com/7d55d03628e1db28ed3fe02522113349>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix:93:3:
```
   |
93 |   installPhase = ''
   |   ^
```
