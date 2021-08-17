From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waybar: 0.9.7 -> 0.9.8
Date: Tue, 17 Aug 2021 14:02:01 +0000
Message-ID: <134418.c900325349@nixpkgs.nixlore.dev>
In-Reply-To: <134418@nixpkgs.nixlore.dev>
References: <134418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134418#issuecomment-900325349
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134418` at 08526fa9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- waybar

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/waybar/default.nix:42:3:
```
   |
42 |   nativeBuildInputs = [
   |   ^
```
