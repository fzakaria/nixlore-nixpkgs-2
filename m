From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-clipboard: init at 1.0
Date: Mon, 08 Mar 2021 20:26:34 +0000
Message-ID: <115450.c793052174@nixpkgs.nixlore.dev>
In-Reply-To: <115450@nixpkgs.nixlore.dev>
References: <115450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115450#issuecomment-793052174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115450` at 2951f6bc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zsh-clipboard <https://gist.github.com/a7f76654c9377c9aa855bce35cc1f9c8>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/zsh-clipboard/default.nix:11:3:
```
   |
11 |   installPhase = ''
   |   ^
```
