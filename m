From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dina-font: use fonttosfnt instead of fontforge to generate OTB files
Date: Wed, 16 Jun 2021 16:43:27 +0000
Message-ID: <126955.c862536324@nixpkgs.nixlore.dev>
In-Reply-To: <126955@nixpkgs.nixlore.dev>
References: <126955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126955#issuecomment-862536324
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126955` at c85211de run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dina-font

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/data/fonts/dina/default.nix:19:3:
```
   |
19 |   patchPhase = "sed -i 's/microsoft-cp1252/ISO8859-1/' *.bdf";
   |   ^
```
