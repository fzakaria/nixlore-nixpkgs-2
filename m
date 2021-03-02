From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: from 6.0.0 to 6.5.0
Date: Tue, 02 Mar 2021 21:23:02 +0000
Message-ID: <114889.c789225930@nixpkgs.nixlore.dev>
In-Reply-To: <114889@nixpkgs.nixlore.dev>
References: <114889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114889#issuecomment-789225930
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114889` at bf6d8c3c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cypress <https://gist.github.com/4fece0f35fa6f519f309ea160cbf3694>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/web/cypress/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
