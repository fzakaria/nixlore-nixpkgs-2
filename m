From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-cli: 9.5.0 -> 9.6.0
Date: Thu, 18 Feb 2021 20:24:09 +0000
Message-ID: <113643.c781612730@nixpkgs.nixlore.dev>
In-Reply-To: <113643@nixpkgs.nixlore.dev>
References: <113643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113643#issuecomment-781612730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113643` at 3d014208 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- atlassian-cli <https://gist.github.com/f6825703b9307c13c8ed2f037b8b09f1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/atlassian-cli/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
