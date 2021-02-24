From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: 0.9.10 -> 0.10.0
Date: Wed, 24 Feb 2021 17:00:00 +0000
Message-ID: <114254.c785222736@nixpkgs.nixlore.dev>
In-Reply-To: <114254@nixpkgs.nixlore.dev>
References: <114254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114254#issuecomment-785222736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114254` at cec4ee2e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metals <https://gist.github.com/f8d52a440e60ea2fec51343b24b0b53a>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/metals/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
