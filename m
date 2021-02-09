From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlpkg: init at 0.1.5
Date: Tue, 09 Feb 2021 20:44:13 +0000
Message-ID: <112558.c776230865@nixpkgs.nixlore.dev>
In-Reply-To: <112558@nixpkgs.nixlore.dev>
References: <112558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112558#issuecomment-776230865
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112558` at 0e0f98fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- smlpkg

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/package-management/smlpkg/default.nix:30:3:
```
   |
30 |   checkPhase = ''
   |   ^
```
