From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.smlar: 2020-04-08 -> 2020-10-07
Date: Wed, 26 May 2021 09:00:35 +0000
Message-ID: <124470.c848599007@nixpkgs.nixlore.dev>
In-Reply-To: <124470@nixpkgs.nixlore.dev>
References: <124470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124470#issuecomment-848599007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124470` at 0c814df8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.smlar (postgresql11Packages.smlar)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/smlar.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
