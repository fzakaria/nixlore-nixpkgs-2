From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broot: 1.2.9 -> 1.3.0
Date: Wed, 28 Apr 2021 12:15:08 +0000
Message-ID: <121012.c828405479@nixpkgs.nixlore.dev>
In-Reply-To: <121012@nixpkgs.nixlore.dev>
References: <121012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121012#issuecomment-828405479
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121012` at 493a8e41 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- broot

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"/bin/' doesn't match anything in file 'src/verb/builtin.rs'
Near pkgs/tools/misc/broot/default.nix:73:0:
```
   |
73 |     description = "An interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands";
   | ^
```
--------

Result of `nixpkgs-review pr 121012` at 493a8e41 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- broot

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"/bin/' doesn't match anything in file 'src/verb/builtin.rs'
Near pkgs/tools/misc/broot/default.nix:73:0:
```
   |
73 |     description = "An interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands";
   | ^
```
