From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: remove phases
Date: Tue, 20 Jul 2021 12:35:44 +0000
Message-ID: <130768.c883357425@nixpkgs.nixlore.dev>
In-Reply-To: <130768@nixpkgs.nixlore.dev>
References: <130768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130768#issuecomment-883357425
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130768` at c4f0723b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- enpass

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/enpass/default.nix:66:5:
```
   |
66 |     installPhase=''
   |     ^
```
