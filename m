From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: fix compatibility with kernels >=5.11
Date: Wed, 03 Mar 2021 02:39:06 +0000
Message-ID: <114933.c789382389@nixpkgs.nixlore.dev>
In-Reply-To: <114933@nixpkgs.nixlore.dev>
References: <114933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114933#issuecomment-789382389
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114933` at fcb969e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- waybar <https://gist.github.com/1ece7a464d261b58d233d0af0e426fd2>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/waybar/default.nix:51:3:
```
   |
51 |   nativeBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 114933` at fcb969e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- waybar <https://gist.github.com/3e1aa8714e1645b0d652b106a6ff4ed4>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/waybar/default.nix:51:3:
```
   |
51 |   nativeBuildInputs = [
   |   ^
```
