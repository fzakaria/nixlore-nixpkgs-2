From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirage-im: 0.6.4 -> 0.7.2
Date: Wed, 08 Sep 2021 12:46:21 +0000
Message-ID: <137094.c915207498@nixpkgs.nixlore.dev>
In-Reply-To: <137094@nixpkgs.nixlore.dev>
References: <137094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137094#issuecomment-915207498
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137094` at 6849e862 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mirage-im
- nixos-install-tools

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/mirage/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/mirage/default.nix:43:15:
```
   |
43 |   patches = [ ./no-plyer.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/instant-messengers/mirage/default.nix:1:47:
```
  |
1 | { lib, stdenv, mkDerivation, fetchFromGitHub, fetchpatch
  |                                               ^
```
--------

Result of `nixpkgs-review pr 137094` at 9f02032c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mirage-im
- nixos-install-tools
