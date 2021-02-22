From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry,mindustry-server: 124.1 -> 125.1
Date: Mon, 22 Feb 2021 15:47:18 +0000
Message-ID: <114008.c783468911@nixpkgs.nixlore.dev>
In-Reply-To: <114008@nixpkgs.nixlore.dev>
References: <114008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114008#issuecomment-783468911
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114008` at 67bd9e90 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- mindustry <https://gist.github.com/1029374275b1544df446a6dc6046f5a1>
- mindustry-server <https://gist.github.com/19a38d9516d0b7b5007129e9bae1375d>
- mindustry-wayland <https://gist.github.com/455d94ca7769078255c7abfc945768e9>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/games/mindustry/default.nix:149:3:
```
    |
149 |   buildPhase = with lib; ''
    |   ^
```
