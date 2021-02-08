From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.52.1 -> 1.53.0
Date: Mon, 08 Feb 2021 00:34:36 +0000
Message-ID: <112350.c774799515@nixpkgs.nixlore.dev>
In-Reply-To: <112350@nixpkgs.nixlore.dev>
References: <112350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112350#issuecomment-774799515
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112350` at d5b5afc4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscodium <https://gist.github.com/cd3083a0b9e7e22621cc8b49ad35cdb7>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/vscode/generic.nix:72:5:
```
   |
72 |     installPhase =
   |     ^
```
