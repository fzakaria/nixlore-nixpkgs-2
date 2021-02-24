From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] any-nix-shell: 1.2.0 -> 1.2.1
Date: Wed, 24 Feb 2021 21:44:35 +0000
Message-ID: <114278.c785405169@nixpkgs.nixlore.dev>
In-Reply-To: <114278@nixpkgs.nixlore.dev>
References: <114278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114278#issuecomment-785405169
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114278` at f42a381c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- any-nix-shell <https://gist.github.com/82b8586ace63c0c84a5057937f621add>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/any-nix-shell/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
