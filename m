From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 7.2.3 -> 7.4.1
Date: Wed, 07 Apr 2021 07:04:17 +0000
Message-ID: <118711.c814660131@nixpkgs.nixlore.dev>
In-Reply-To: <118711@nixpkgs.nixlore.dev>
References: <118711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118711#issuecomment-814660131
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118711` at 5df9c14c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nomachine-client

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/admin/nomachine-client/default.nix:42:5:
```
   |
42 |     installPhase = ''
   |     ^
```
