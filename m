From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: unstable-2020-10-02 -> unstable-2021-05-18
Date: Sun, 06 Jun 2021 15:06:18 +0000
Message-ID: <125943.c855413705@nixpkgs.nixlore.dev>
In-Reply-To: <125943@nixpkgs.nixlore.dev>
References: <125943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125943#issuecomment-855413705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125943` at 36785cc6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flips

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/compression/flips/default.nix:16:15:
```
   |
16 |   patches = [ ./use-system-libdivsufsort.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/compression/flips/default.nix:18:3:
```
   |
18 |   buildPhase = "./make.sh";
   |   ^
```
