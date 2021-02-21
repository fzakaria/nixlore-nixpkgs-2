From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkhttpd: 1.12 -> 1.13
Date: Sun, 21 Feb 2021 15:56:34 +0000
Message-ID: <113921.c782879963@nixpkgs.nixlore.dev>
In-Reply-To: <113921@nixpkgs.nixlore.dev>
References: <113921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113921#issuecomment-782879963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113921` at 5a3fcec5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- darkhttpd <https://gist.github.com/802e5cafaec1712af3cd6373007dbb6b>
- qdigidoc <https://gist.github.com/9970f88792bc7d0231f32843dab4a182>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/darkhttpd/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
