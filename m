From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eureka-editor: 1.21 -> 1.27b
Date: Sat, 17 Jul 2021 17:57:54 +0000
Message-ID: <130468.c881936098@nixpkgs.nixlore.dev>
In-Reply-To: <130468@nixpkgs.nixlore.dev>
References: <130468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130468#issuecomment-881936098
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130468` at db90f156 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eureka-editor

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-o root ' doesn't match anything in file 'Makefile'
Near pkgs/applications/misc/eureka-editor/default.nix:34:0:
```
   |
34 |     description = "A map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/eureka-editor/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
