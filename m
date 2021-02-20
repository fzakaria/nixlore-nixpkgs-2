From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: add password list to output
Date: Sat, 20 Feb 2021 17:02:46 +0000
Message-ID: <113798.c782715494@nixpkgs.nixlore.dev>
In-Reply-To: <113798@nixpkgs.nixlore.dev>
References: <113798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113798#issuecomment-782715494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113798` at 34d8402f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mysqltuner <https://gist.github.com/6b881c30f28ffcf8c339731351e8e7fe>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/mysqltuner/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
