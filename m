From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sameboy: 0.13.6 -> 0.14.1
Date: Sat, 27 Feb 2021 19:23:43 +0000
Message-ID: <114583.c787122549@nixpkgs.nixlore.dev>
In-Reply-To: <114583@nixpkgs.nixlore.dev>
References: <114583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114583#issuecomment-787122549
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114583` at 1aa90bbb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sameboy <https://gist.github.com/353e7fe9e652d0e289714f0b673f080a>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/misc/emulators/sameboy/default.nix:22:3:
```
   |
22 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114583` at 1aa90bbb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sameboy <https://gist.github.com/b41152e280a8fe1a261e4d61ea7b7b65>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/misc/emulators/sameboy/default.nix:22:3:
```
   |
22 |   patchPhase = ''
   |   ^
```
