From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: 0.11.1 -> 0.13.1
Date: Wed, 12 May 2021 05:16:22 +0000
Message-ID: <122675.c839446574@nixpkgs.nixlore.dev>
In-Reply-To: <122675@nixpkgs.nixlore.dev>
References: <122675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122675#issuecomment-839446574
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122675` at f75b9fe4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tiscamera

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/os-specific/linux/tiscamera/default.nix:86:3:
```
   |
86 |   checkPhase = "ctest --force-new-ctest-process -E gstreamer";
   |   ^
```
