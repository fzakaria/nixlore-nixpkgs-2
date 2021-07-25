From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Sun, 25 Jul 2021 10:33:48 +0000
Message-ID: <131262.c886180502@nixpkgs.nixlore.dev>
In-Reply-To: <131262@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#issuecomment-886180502
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131262` at bfd1f4db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- java-language-server

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/java/java-language-server/default.nix:68:3:
```
   |
68 |   installPhase = ''
   |   ^
```
