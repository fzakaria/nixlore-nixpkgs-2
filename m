From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.0 -> 7.1.3
Date: Fri, 12 Mar 2021 16:01:15 +0000
Message-ID: <116068.c797584265@nixpkgs.nixlore.dev>
In-Reply-To: <116068@nixpkgs.nixlore.dev>
References: <116068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116068#issuecomment-797584265
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116068` at 81237434 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- powershell <https://gist.github.com/ab3da54b728321beb7e3fd88fae91d0b>
- zoxide <https://gist.github.com/23c3d16de319ee82f1056d4b73bee3a0>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/powershell/default.nix:29:3:
```
   |
29 |   installPhase =
   |   ^
```
