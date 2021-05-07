From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.6.1 -> 6.12.2
Date: Fri, 07 May 2021 19:46:27 +0000
Message-ID: <122047.c834729897@nixpkgs.nixlore.dev>
In-Reply-To: <122047@nixpkgs.nixlore.dev>
References: <122047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122047#issuecomment-834729897
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122047` at 398ea309 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xmrig

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/xmrig/default.nix:19:15:
```
   |
19 |   patches = [ ./msr-check.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/xmrig/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
