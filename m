From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 3.1.1 -> 3.2.0
Date: Tue, 09 Mar 2021 17:02:51 +0000
Message-ID: <115548.c794167592@nixpkgs.nixlore.dev>
In-Reply-To: <115548@nixpkgs.nixlore.dev>
References: <115548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115548#issuecomment-794167592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115548` at c590781d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sabnzbd <https://gist.github.com/150f65323f3463d3a6940f8a2b2a51e1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sabnzbd/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
