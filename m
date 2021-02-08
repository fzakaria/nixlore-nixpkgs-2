From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iconpack-jade: 1.24 -> 1.25
Date: Mon, 08 Feb 2021 02:16:42 +0000
Message-ID: <112355.c774822715@nixpkgs.nixlore.dev>
In-Reply-To: <112355@nixpkgs.nixlore.dev>
References: <112355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112355#issuecomment-774822715
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112355` at 5e025b25 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- iconpack-jade <https://gist.github.com/613821445d66a8c77e8fc51b379820d6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/iconpack-jade/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
