From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: 1.2.1 -> 1.3.0
Date: Thu, 18 Feb 2021 04:23:48 +0000
Message-ID: <113546.c781039551@nixpkgs.nixlore.dev>
In-Reply-To: <113546@nixpkgs.nixlore.dev>
References: <113546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113546#issuecomment-781039551
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113546` at 548460f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- swappy <https://gist.github.com/668e686410d1ffd6437773de66466c73>

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/swappy/default.nix:27:3:
```
   |
27 |   nativeBuildInputs = [ glib meson ninja pkg-config cmake scdoc ];
   |   ^
```
- warning: unused-argument

Unused argument: `gio-sharp`.
Near pkgs/applications/misc/swappy/default.nix:12:3:
```
   |
12 | , gio-sharp
   |   ^
```
--------

Result of `nixpkgs-review pr 113546` at 548460f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- swappy <https://gist.github.com/e9f97c86072ae751170901f05b971bc6>

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/swappy/default.nix:27:3:
```
   |
27 |   nativeBuildInputs = [ glib meson ninja pkg-config cmake scdoc ];
   |   ^
```
- warning: unused-argument

Unused argument: `gio-sharp`.
Near pkgs/applications/misc/swappy/default.nix:12:3:
```
   |
12 | , gio-sharp
   |   ^
```
