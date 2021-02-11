From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: add desktop file, maintainer; other fixups
Date: Thu, 11 Feb 2021 13:07:24 +0000
Message-ID: <112767.c777443022@nixpkgs.nixlore.dev>
In-Reply-To: <112767@nixpkgs.nixlore.dev>
References: <112767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112767#issuecomment-777443022
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112767` at e63f8b2a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gkrellm <https://gist.github.com/7b64ad7b905f8c4b65aa929f7a6bb063>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/gkrellm/default.nix:61:5:
```
   |
61 |     maintainers = [ ];
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/gkrellm/default.nix:35:3:
```
   |
35 |   patchPhase = ''
   |   ^
```
