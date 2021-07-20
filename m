From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-ecard: deprecate phases
Date: Tue, 20 Jul 2021 12:07:27 +0000
Message-ID: <130765.c883339778@nixpkgs.nixlore.dev>
In-Reply-To: <130765@nixpkgs.nixlore.dev>
References: <130765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130765#issuecomment-883339778
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130765` at c0664f56 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- open-ecard

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/open-ecard/default.nix:60:5:
```
   |
60 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/open-ecard/default.nix:40:3:
```
   |
40 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130765` at c0664f56 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- open-ecard
