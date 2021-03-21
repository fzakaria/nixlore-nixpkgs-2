From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openimageio, Blender: fix failing builds
Date: Sun, 21 Mar 2021 17:43:32 +0000
Message-ID: <117128.c803630375@nixpkgs.nixlore.dev>
In-Reply-To: <117128@nixpkgs.nixlore.dev>
References: <117128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117128#issuecomment-803630375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117128` at eda7d615 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- embree
- embree2
- luxcorerender

  2 packages failed to build:

- appleseed <https://gist.github.com/ca23e419be5ae40c8473aa923d1db476>
- natron <https://gist.github.com/ef8dab82bc7684865251bb4a32f70dea>

  3 packages built successfully:

- openimageio <https://gist.github.com/033ed37517203690bc33fb849cc3206f>
- openimageio2 <https://gist.github.com/83606e2e316d8f24282380e940b9b731>
- osl <https://gist.github.com/eba9901449cd0574c868a45b5c12b808>

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/openimageio/2.x.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/openimageio/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, boost, cmake, ilmbase, libjpeg, libpng, libtiff
  |                                 ^
```
--------

Result of `nixpkgs-review pr 117128` at eda7d615 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- appleseed
- blender
- embree2
- luxcorerender

  5 packages built successfully:

- embree <https://gist.github.com/4c46b4505206816c1ae7e20bff4bb7fd>
- natron
- openimageio <https://gist.github.com/715482633977d2fdc95e55efd371f419>
- openimageio2 <https://gist.github.com/ba9268406bdbe74283194a4c76a0adf4>
- osl <https://gist.github.com/e86ddeb996612615373c020bd2755508>

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/openimageio/2.x.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/openimageio/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, boost, cmake, ilmbase, libjpeg, libpng, libtiff
  |                                 ^
```
