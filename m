From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waffle: 1.6.1 -> 1.7.0
Date: Tue, 23 Mar 2021 12:48:08 +0000
Message-ID: <117346.c804875019@nixpkgs.nixlore.dev>
In-Reply-To: <117346@nixpkgs.nixlore.dev>
References: <117346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117346#issuecomment-804875019
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117346` at 30c15a7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- piglit
- waffle

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/waffle/default.nix:53:3:
```
   |
53 |   nativeBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 117346` at 30c15a7d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- piglit
- waffle

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/waffle/default.nix:53:3:
```
   |
53 |   nativeBuildInputs = [
   |   ^
```
