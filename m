From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 4.2.2 -> 4.3.0
Date: Wed, 10 Feb 2021 14:40:39 +0000
Message-ID: <112653.c776753126@nixpkgs.nixlore.dev>
In-Reply-To: <112653@nixpkgs.nixlore.dev>
References: <112653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112653#issuecomment-776753126
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112653` at 00398b9d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- liquibase <https://gist.github.com/74f8065014a6245470c05deeb38944c1>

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
