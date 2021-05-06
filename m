From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: 5.3.3 -> 5.4.0
Date: Thu, 06 May 2021 12:25:48 +0000
Message-ID: <121909.c833481144@nixpkgs.nixlore.dev>
In-Reply-To: <121909@nixpkgs.nixlore.dev>
References: <121909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121909#issuecomment-833481144
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121909` at 8cdab19f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- appgate-sdp

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/appgate-sdp/default.nix:127:3:
```
    |
127 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 121909` at 8cdab19f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- appgate-sdp
