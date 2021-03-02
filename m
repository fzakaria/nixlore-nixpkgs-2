From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: add required libraries to library path
Date: Tue, 02 Mar 2021 11:38:09 +0000
Message-ID: <114820.c788844510@nixpkgs.nixlore.dev>
In-Reply-To: <114820@nixpkgs.nixlore.dev>
References: <114820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114820#issuecomment-788844510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114820` at abd68595 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hyper <https://gist.github.com/63d743a9a90504072c1d6dbdfbf924ce>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/terminal-emulators/hyper/default.nix:56:3:
```
   |
56 |   installPhase = ''
   |   ^
```
