From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: add setuptools_scm dependency
Date: Fri, 02 Apr 2021 17:46:50 +0000
Message-ID: <118334.c812637392@nixpkgs.nixlore.dev>
In-Reply-To: <118334@nixpkgs.nixlore.dev>
References: <118334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118334#issuecomment-812637392
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118334` at 1526abb2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- deja-dup
- duplicity
- duply

  3 suggestions:

- warning: unused-argument

Unused argument: `backblaze-b2`.
Near pkgs/tools/backup/duplicity/default.nix:12:3:
```
   |
12 | , backblaze-b2
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/backup/duplicity/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/backup/duplicity/default.nix:37:5:
```
   |
37 |     ./linux-disable-timezone-test.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 118334` at 1526abb2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- deja-dup
- duplicity
- duply

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/backup/duplicity/default.nix:37:5:
```
   |
37 |     ./linux-disable-timezone-test.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/backup/duplicity/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `backblaze-b2`.
Near pkgs/tools/backup/duplicity/default.nix:12:3:
```
   |
12 | , backblaze-b2
   |   ^
```
