From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge: Allow disabling libredirect
Date: Tue, 25 May 2021 05:47:38 +0000
Message-ID: <124334.c847554249@nixpkgs.nixlore.dev>
In-Reply-To: <124334@nixpkgs.nixlore.dev>
References: <124334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124334#issuecomment-847554249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124334` at 9ddccfdb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sublime-merge
- sublime-merge-dev

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/sublime-merge/common.nix:96:3:
```
   |
96 |   installPhase = ''
   |   ^
```
