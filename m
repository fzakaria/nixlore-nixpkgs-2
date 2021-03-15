From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add update script, and 1.5.3 -> 1.5.4
Date: Mon, 15 Mar 2021 22:27:56 +0000
Message-ID: <116466.c799796953@nixpkgs.nixlore.dev>
In-Reply-To: <116466@nixpkgs.nixlore.dev>
References: <116466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116466#issuecomment-799796953
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116466` at b232f56e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- julia <https://gist.github.com/1723a6e9c7655aefc5664f27f7218a58> (julia_15)

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/julia/1.5.nix:37:5:
```
   |
37 |     ./use-system-utf8proc-julia-1.3.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/compilers/julia/1.5.nix:1:36:
```
  |
1 | { lib, stdenv, fetchurl, fetchzip, fetchFromGitHub
  |                                    ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/compilers/julia/1.5.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, fetchzip, fetchFromGitHub
  |                ^
```
