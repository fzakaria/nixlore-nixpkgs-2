From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwe: init at 0.15.3
Date: Mon, 07 Jun 2021 18:58:27 +0000
Message-ID: <126110.c856181779@nixpkgs.nixlore.dev>
In-Reply-To: <126110@nixpkgs.nixlore.dev>
References: <126110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126110#issuecomment-856181779
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126110` at 2f3e0cf3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.injector
- python39Packages.injector

--------

Result of `nixpkgs-review pr 126110` at 2f3e0cf3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- gwe

  2 packages built successfully:

- python38Packages.injector
- python39Packages.injector

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/tools/misc/gwe/default.nix:53:3:
```
   |
53 |   nativeBuildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/misc/gwe/default.nix:5:3:
```
  |
5 | , makeWrapper
  |   ^
```
