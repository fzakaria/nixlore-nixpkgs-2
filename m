From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.9.5 -> 0.9.7
Date: Thu, 15 Apr 2021 20:23:34 +0000
Message-ID: <119561.c820707952@nixpkgs.nixlore.dev>
In-Reply-To: <119561@nixpkgs.nixlore.dev>
References: <119561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119561#issuecomment-820707952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119561` at df4e7e68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- waybar

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/waybar/default.nix:40:3:
```
   |
40 |   nativeBuildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/waybar/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
