From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimg: 2.9.4 -> 2.9.6
Date: Fri, 12 Feb 2021 05:34:40 +0000
Message-ID: <112856.c777984913@nixpkgs.nixlore.dev>
In-Reply-To: <112856@nixpkgs.nixlore.dev>
References: <112856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112856#issuecomment-777984913
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112856` at 44d0a096 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- cimg <https://gist.github.com/a37dd78671df21f8ae71e4df84d09566>
- phash <https://gist.github.com/8556fa12c626cbaf518ac3ef2328f467>
- wxcam <https://gist.github.com/59c1a9e2a91f6188cd8a0f6f6cf1bbed>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/cimg/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
