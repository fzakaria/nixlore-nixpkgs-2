From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 4.3.0 -> 4.3.1
Date: Sun, 14 Feb 2021 04:09:00 +0000
Message-ID: <113078.c778720634@nixpkgs.nixlore.dev>
In-Reply-To: <113078@nixpkgs.nixlore.dev>
References: <113078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113078#issuecomment-778720634
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113078` at 52bb4af0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- liquibase <https://gist.github.com/f3a514c074fd16fb1ecb9b26dca12c9c>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/database/liquibase/default.nix:63:5:
```
   |
63 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/database/liquibase/default.nix:26:3:
```
   |
26 |   installPhase =
   |   ^
```
