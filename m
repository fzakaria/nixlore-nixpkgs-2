From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: 20200907 -> 20210224
Date: Sat, 15 May 2021 09:14:43 +0000
Message-ID: <123078.c841627835@nixpkgs.nixlore.dev>
In-Reply-To: <123078@nixpkgs.nixlore.dev>
References: <123078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123078#issuecomment-841627835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123078` at 7425cf3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hdhomerun-config-gui

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/hdhomerun-config-gui/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123078` at 7425cf3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hdhomerun-config-gui
