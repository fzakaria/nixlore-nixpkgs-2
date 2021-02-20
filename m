From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.30 -> 6.0.31
Date: Sat, 20 Feb 2021 11:40:24 +0000
Message-ID: <113766.c782611966@nixpkgs.nixlore.dev>
In-Reply-To: <113766@nixpkgs.nixlore.dev>
References: <113766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113766#issuecomment-782611966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113766` at f49a63ec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metasploit <https://gist.github.com/ec96b3ee147ef3f700d757b56e56881a>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/metasploit/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
