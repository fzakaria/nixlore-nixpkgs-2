From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: use ffmpeg instead of ffmpeg_3
Date: Thu, 20 May 2021 12:57:01 +0000
Message-ID: <123796.c845092946@nixpkgs.nixlore.dev>
In-Reply-To: <123796@nixpkgs.nixlore.dev>
References: <123796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123796#issuecomment-845092946
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123796` at 27872b08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- betaflight-configurator
- nwjs
- nwjs-sdk

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/nwjs/default.nix:55:3:
```
   |
55 |   installPhase =
   |   ^
```
