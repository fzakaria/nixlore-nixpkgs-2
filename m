From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkgnutella: 1.2.0 -> 1.2.1
Date: Mon, 19 Jul 2021 09:22:20 +0000
Message-ID: <130612.c882393359@nixpkgs.nixlore.dev>
In-Reply-To: <130612@nixpkgs.nixlore.dev>
References: <130612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130612#issuecomment-882393359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130612` at 6591b6bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gtkgnutella

  2 suggestions:

- warning: unused-argument

Unused argument: `binutils`.
Near pkgs/tools/networking/p2p/gtk-gnutella/default.nix:13:3:
```
   |
13 | , binutils
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/networking/p2p/gtk-gnutella/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 130612` at 6591b6bc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gtkgnutella
