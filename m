From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-theme-feedly: 2.5.0 -> 2.7.1
Date: Sat, 13 Mar 2021 17:13:56 +0000
Message-ID: <116223.c798648348@nixpkgs.nixlore.dev>
In-Reply-To: <116223@nixpkgs.nixlore.dev>
References: <116223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116223#issuecomment-798648348
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116223` at 74f0c16e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tt-rss-theme-feedly <https://gist.github.com/68d55aff074d9dcbfd6aad50b9f4a4ce>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/tt-rss/theme-feedly/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
