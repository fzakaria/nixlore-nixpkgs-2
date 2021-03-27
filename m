From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: 3.2.64 -> 3.3.101
Date: Sat, 27 Mar 2021 20:07:16 +0000
Message-ID: <117831.c808795255@nixpkgs.nixlore.dev>
In-Reply-To: <117831@nixpkgs.nixlore.dev>
References: <117831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117831#issuecomment-808795255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117831` at 0c39926e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- tabnine
- vimPlugins.compe-tabnine
- vimPlugins.completion-tabnine

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/tabnine/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/tabnine/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
