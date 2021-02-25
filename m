From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.19.88 -> 1.20.110
Date: Thu, 25 Feb 2021 04:34:02 +0000
Message-ID: <114313.c785604815@nixpkgs.nixlore.dev>
In-Reply-To: <114313@nixpkgs.nixlore.dev>
References: <114313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114313#issuecomment-785604815
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114313` at 504a933d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- brave <https://gist.github.com/a528fc12bc88d128a8cf07dd45da16a2>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/brave/default.nix:109:3:
```
    |
109 |   installPhase = ''
    |   ^
```
