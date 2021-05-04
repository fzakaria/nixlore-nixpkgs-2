From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_opera:_68.0.3618.36_=E2=86=92_76.0.4017.94?=
Date: Tue, 04 May 2021 15:09:36 +0000
Message-ID: <121700.c832017977@nixpkgs.nixlore.dev>
In-Reply-To: <121700@nixpkgs.nixlore.dev>
References: <121700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121700#issuecomment-832017977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121700` at 6a03a62a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- opera

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/browsers/opera/default.nix:122:3:
```
    |
122 |   meta = with lib; {
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/opera/default.nix:116:3:
```
    |
116 |   installPhase = ''
    |   ^
```
