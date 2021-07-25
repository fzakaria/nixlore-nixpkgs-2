From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soapui: 5.5.0 -> 5.6.0
Date: Sun, 25 Jul 2021 08:16:58 +0000
Message-ID: <131307.c886165157@nixpkgs.nixlore.dev>
In-Reply-To: <131307@nixpkgs.nixlore.dev>
References: <131307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131307#issuecomment-886165157
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131307` at fe763ec5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- soapui

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/soapui/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/soapui/default.nix:23:5:
```
   |
23 |     (writeText "soapui-${version}.patch" ''
   |     ^
```
