From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.29 -> 6.0.30
Date: Wed, 17 Feb 2021 23:26:58 +0000
Message-ID: <113531.c780921375@nixpkgs.nixlore.dev>
In-Reply-To: <113531@nixpkgs.nixlore.dev>
References: <113531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113531#issuecomment-780921375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113531` at e750106e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metasploit <https://gist.github.com/03ce989bf315582316a27f3945d1ae88>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/metasploit/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
