From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: use ffmpeg instead of ffmpeg_3
Date: Thu, 20 May 2021 12:26:24 +0000
Message-ID: <123799.c845057974@nixpkgs.nixlore.dev>
In-Reply-To: <123799@nixpkgs.nixlore.dev>
References: <123799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123799#issuecomment-845057974
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123799` at 893c06f9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- manim

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/applications/video/manim/default.nix:1:32:
```
  |
1 | { lib, buildPythonApplication, fetchFromGitHub, pythonOlder, file, fetchpatch
  |                                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/video/manim/default.nix:16:15:
```
   |
16 |   patches = [ ./remove-dependency-constraints.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/video/manim/default.nix:1:68:
```
  |
1 | { lib, buildPythonApplication, fetchFromGitHub, pythonOlder, file, fetchpatch
  |                                                                    ^
```
--------

Result of `nixpkgs-review pr 123799` at 893c06f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- manim

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/video/manim/default.nix:1:68:
```
  |
1 | { lib, buildPythonApplication, fetchFromGitHub, pythonOlder, file, fetchpatch
  |                                                                    ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/applications/video/manim/default.nix:1:32:
```
  |
1 | { lib, buildPythonApplication, fetchFromGitHub, pythonOlder, file, fetchpatch
  |                                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/video/manim/default.nix:16:15:
```
   |
16 |   patches = [ ./remove-dependency-constraints.patch ];
   |               ^
```
