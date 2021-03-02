From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Tue, 02 Mar 2021 19:53:48 +0000
Message-ID: <114879.c789171678@nixpkgs.nixlore.dev>
In-Reply-To: <114879@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#issuecomment-789171678
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114879` at b3e02cb9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- callaudiod <https://gist.github.com/aec7666f5ee97550d8e33c2cd74cc8d6>
- calls <https://gist.github.com/12f5ce210b305cb452c0e4b863d1fa86>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/networking/calls/default.nix:40:3:
```
   |
40 |   nativeBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 114879` at b3e02cb9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- callaudiod <https://gist.github.com/18aa3527c3c6d683625840bf1e33eb95>
- calls <https://gist.github.com/e4546ba1897e2d6dd5c8b709fe3df8ed>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/networking/calls/default.nix:40:3:
```
   |
40 |   nativeBuildInputs = [
   |   ^
```
