From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvise: init at 2.1.0
Date: Wed, 24 Feb 2021 02:03:35 +0000
Message-ID: <114197.c784685265@nixpkgs.nixlore.dev>
In-Reply-To: <114197@nixpkgs.nixlore.dev>
References: <114197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114197#issuecomment-784685265
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114197` at a55096a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cvise <https://gist.github.com/2d92d820f5b789571f0b2add2d4303e4>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/misc/cvise/default.nix:17:15:
```
   |
17 |   patches = [ ./unifdef.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/misc/cvise/default.nix:2:3:
```
  |
2 | , stdenv, clang-unwrapped, llvm, unifdef
  |   ^
```
--------

Result of `nixpkgs-review pr 114197` at a55096a0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cvise <https://gist.github.com/54f32ffb9f60e791efcc5c8846572249>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/misc/cvise/default.nix:17:15:
```
   |
17 |   patches = [ ./unifdef.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/misc/cvise/default.nix:2:3:
```
  |
2 | , stdenv, clang-unwrapped, llvm, unifdef
  |   ^
```
