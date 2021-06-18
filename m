From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] appgate-sdp: 5.4.0 -> 5.4.2
Date: Fri, 18 Jun 2021 21:01:21 +0000
Message-ID: <127366.c864271592@nixpkgs.nixlore.dev>
In-Reply-To: <127366@nixpkgs.nixlore.dev>
References: <127366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127366#issuecomment-864271592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127366` at 450eab40 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
