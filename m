From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.6.2 -> 1.6.3
Date: Thu, 25 Feb 2021 19:22:30 +0000
Message-ID: <114390.c786142502@nixpkgs.nixlore.dev>
In-Reply-To: <114390@nixpkgs.nixlore.dev>
References: <114390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114390#issuecomment-786142502
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114390` at 7ac05f78 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- vault <https://gist.github.com/59a2f49d61cfe09a6a8cfeafb19d726d>
- vault-bin <https://gist.github.com/420e497a0f181e9cf7792f09819adc7c>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/vault/vault-bin.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114390` at 7ac05f78 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- vault <https://gist.github.com/cbc7ca9aaac8552c483877c082d50866>
- vault-bin <https://gist.github.com/0f210428e1c398e8c2945867d222a01c>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/vault/vault-bin.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
