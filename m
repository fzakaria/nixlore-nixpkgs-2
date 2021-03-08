From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.31 -> 6.0.33
Date: Mon, 08 Mar 2021 07:46:49 +0000
Message-ID: <115384.c792547684@nixpkgs.nixlore.dev>
In-Reply-To: <115384@nixpkgs.nixlore.dev>
References: <115384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115384#issuecomment-792547684
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115384` at 3c24c962 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metasploit <https://gist.github.com/bd19d272ab2edb9b7ed04eaf99635346>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/metasploit/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
