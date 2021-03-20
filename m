From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mksh: fix license
Date: Sat, 20 Mar 2021 19:04:53 +0000
Message-ID: <117048.c803446580@nixpkgs.nixlore.dev>
In-Reply-To: <117048@nixpkgs.nixlore.dev>
References: <117048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117048#issuecomment-803446580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117048` at 36a43891 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mksh <https://gist.github.com/f9513b15dfca0f19bb6064b4027d8de9>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/shells/mksh/default.nix:25:3:
```
   |
25 |   buildPhase = "sh ./Build.sh -r";
   |   ^
```
--------

Result of `nixpkgs-review pr 117048` at 36a43891 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kwalletcli <https://gist.github.com/f03b5377b54fba18e4eaf52436ea5729>
- mksh <https://gist.github.com/84d9112caac0c91095610a0ae44fc60e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/shells/mksh/default.nix:25:3:
```
   |
25 |   buildPhase = "sh ./Build.sh -r";
   |   ^
```
