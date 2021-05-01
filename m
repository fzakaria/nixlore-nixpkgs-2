From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: init at 0.5.1
Date: Sat, 01 May 2021 20:45:15 +0000
Message-ID: <121422.c830691931@nixpkgs.nixlore.dev>
In-Reply-To: <121422@nixpkgs.nixlore.dev>
References: <121422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121422#issuecomment-830691931
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121422` at 57101dbb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- goverlay

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/graphics/goverlay/default.nix:87:3:
```
   |
87 |   buildPhase = ''
   |   ^
```
