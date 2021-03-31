From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-import: fix plugin usage
Date: Wed, 31 Mar 2021 14:56:43 +0000
Message-ID: <118143.c811133403@nixpkgs.nixlore.dev>
In-Reply-To: <118143@nixpkgs.nixlore.dev>
References: <118143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118143#issuecomment-811133403
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118143` at 21980dd4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passExtensions.pass-import

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/pass/extensions/import.nix:25:15:
```
   |
25 |   patches = [ ./0001-Fix-installation-with-Nix.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/security/pass/extensions/import.nix:1:62:
```
  |
1 | { lib, stdenv, fetchFromGitHub, pythonPackages, makeWrapper, fetchpatch }:
  |                                                              ^
```
