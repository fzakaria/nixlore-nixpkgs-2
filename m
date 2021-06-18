From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.9 -> 4.0.7
Date: Fri, 18 Jun 2021 18:28:22 +0000
Message-ID: <127384.c864207708@nixpkgs.nixlore.dev>
In-Reply-To: <127384@nixpkgs.nixlore.dev>
References: <127384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127384#issuecomment-864207708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127384` at b1d42dbe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- graylog

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/graylog/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/graylog/default.nix:29:5:
```
   |
29 |     license     = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 127384` at b1d42dbe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- graylog

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/graylog/default.nix:29:5:
```
   |
29 |     license     = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/graylog/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
