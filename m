From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-ansi: 0.2.3 -> 0.2.4
Date: Mon, 10 May 2021 20:30:12 +0000
Message-ID: <122479.c837290117@nixpkgs.nixlore.dev>
In-Reply-To: <122479@nixpkgs.nixlore.dev>
References: <122479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122479#issuecomment-837290117
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122479` at 2d5cb58f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kakounePlugins.kak-ansi

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:46:5:
```
   |
46 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 122479` at 2d5cb58f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kakounePlugins.kak-ansi

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:46:5:
```
   |
46 |     installPhase = ''
   |     ^
```
