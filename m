From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-cli: 1.4.0 -> 1.4.1
Date: Mon, 29 Mar 2021 21:10:19 +0000
Message-ID: <117956.c809716670@nixpkgs.nixlore.dev>
In-Reply-To: <117956@nixpkgs.nixlore.dev>
References: <117956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117956#issuecomment-809716670
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117956` at 44479cef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- diesel-cli

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/diesel-cli/default.nix:79:5:
```
   |
79 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/diesel-cli/default.nix:62:3:
```
   |
62 |   checkPhase = optionalString sqliteSupport ''
   |   ^
```
