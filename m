From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solo5: install ocaml bindings for all targets that are enabled
Date: Thu, 18 Mar 2021 00:15:37 +0000
Message-ID: <116685.c801523275@nixpkgs.nixlore.dev>
In-Reply-To: <116685@nixpkgs.nixlore.dev>
References: <116685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116685#issuecomment-801523275
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116685` at 1512d267 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- solo5 <https://gist.github.com/4e3c3cddb10800ac937f164db22e6e13>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/os-specific/solo5/default.nix:56:3:
```
   |
56 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116685` at 1512d267 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- solo5 <https://gist.github.com/588acbe7199536413d109a40e66918c4>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/os-specific/solo5/default.nix:56:3:
```
   |
56 |   checkPhase = ''
   |   ^
```
