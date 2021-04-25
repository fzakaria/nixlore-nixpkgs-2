From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.libopenshot: use ffmpeg instead of ffmpeg_3
Date: Sun, 25 Apr 2021 14:55:15 +0000
Message-ID: <120600.c826337695@nixpkgs.nixlore.dev>
In-Reply-To: <120600@nixpkgs.nixlore.dev>
References: <120600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120600#issuecomment-826337695
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120600` at 3af3db20 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- libsForQt5.libopenshot (libsForQt515.libopenshot ,plasma5Packages.libopenshot)
- libsForQt512.libopenshot
- libsForQt514.libopenshot
- openshot-qt

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/openshot-qt/libopenshot.nix:38:3:
```
   |
38 |   buildInputs =
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/openshot-qt/libopenshot.nix:23:5:
```
   |
23 |     (fetchpatch {
   |     ^
```
- warning: unused-argument

Unused argument: `unittest-cpp`.
Near pkgs/applications/video/openshot-qt/libopenshot.nix:5:3:
```
  |
5 | , unittest-cpp, cppzmq, zeromq
  |   ^
```
--------

Result of `nixpkgs-review pr 120600` at 3af3db20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- libsForQt5.libopenshot (libsForQt515.libopenshot ,plasma5Packages.libopenshot)
- libsForQt512.libopenshot
- libsForQt514.libopenshot
- openshot-qt
