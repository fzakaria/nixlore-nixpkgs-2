From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixUnstable: 2.4pre20210601_5985b8b -> 2.4pre20210707_02dd6bb
Date: Thu, 08 Jul 2021 01:07:56 +0000
Message-ID: <129574.c876038565@nixpkgs.nixlore.dev>
In-Reply-To: <129574@nixpkgs.nixlore.dev>
References: <129574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129574#issuecomment-876038565
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129574` at 51d480aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- boehmgc_nix
- boehmgc_nixUnstable
- hydra-unstable
- nix-update
- nixUnstable
- nixpkgs-review

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/package-management/nix/default.nix:1:35:
```
  |
1 | { lib, fetchurl, fetchFromGitHub, fetchpatch, callPackage
  |                                   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:73:17:
```
   |
73 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
--------

Result of `nixpkgs-review pr 129574` at 51d480aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- boehmgc_nix
- boehmgc_nixUnstable
- hydra-unstable
- nix-update
- nixUnstable
- nixpkgs-review
