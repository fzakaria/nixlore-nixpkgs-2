From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: fix missing player error
Date: Fri, 13 Aug 2021 10:42:26 +0000
Message-ID: <133568.c898366599@nixpkgs.nixlore.dev>
In-Reply-To: <133568@nixpkgs.nixlore.dev>
References: <133568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133568#issuecomment-898366599
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133568` at 5d4534d4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- streamlink-twitch-gui-bin

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/video/streamlink-twitch-gui/bin.nix:125:20:
```
    |
125 |     downloadPage = https://github.com/streamlink/streamlink-twitch-gui/releases;
    |                    ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/streamlink-twitch-gui/bin.nix:94:3:
```
   |
94 |   installPhase = ''
   |   ^
```
