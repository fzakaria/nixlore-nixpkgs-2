From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cen64: init at unstable-2020-02-20
Date: Sat, 20 Feb 2021 04:11:10 +0000
Message-ID: <113750.c782555835@nixpkgs.nixlore.dev>
In-Reply-To: <113750@nixpkgs.nixlore.dev>
References: <113750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113750#issuecomment-782555835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113750` at 8d117ad7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cen64 <https://gist.github.com/de80c5406f06ffdaa3857132f71dc898>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/cen64/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
