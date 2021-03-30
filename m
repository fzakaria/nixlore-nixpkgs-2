From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: 1.1.0 -> 1.2.0
Date: Tue, 30 Mar 2021 13:05:23 +0000
Message-ID: <118060.c810218495@nixpkgs.nixlore.dev>
In-Reply-To: <118060@nixpkgs.nixlore.dev>
References: <118060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118060#issuecomment-810218495
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118060` at 78ff0840 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grex

  2 suggestions:

- warning: unused-argument

Unused argument: `libiconv`.
Near pkgs/tools/misc/grex/default.nix:6:3:
```
  |
6 | , libiconv
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/grex/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 118060` at 78ff0840 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- grex

  2 suggestions:

- warning: unused-argument

Unused argument: `libiconv`.
Near pkgs/tools/misc/grex/default.nix:6:3:
```
  |
6 | , libiconv
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/grex/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
