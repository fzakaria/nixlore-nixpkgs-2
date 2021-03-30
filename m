From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-xpanes: 4.1.2 -> 4.1.3
Date: Tue, 30 Mar 2021 21:26:13 +0000
Message-ID: <118102.c810588601@nixpkgs.nixlore.dev>
In-Reply-To: <118102@nixpkgs.nixlore.dev>
References: <118102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118102#issuecomment-810588601
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118102` at 5e003946 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tmux-xpanes

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/tmux-xpanes/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
