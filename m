From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Thu, 25 Apr 2024 09:55:23 +0000
Message-ID: <228586.c2076807105@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-2076807105
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding `inputs.nixpkgs.follows = "nixpkgs";` to Hyprland input, I get this:

```
warning: Git tree '/home/simon/Data1/GIT/Other/dotfiles' is dirty
building the system configuration...
warning: Git tree '/home/simon/Data1/GIT/Other/dotfiles' is dirty
error: builder for '/nix/store/7f2jj772a666gjg9wkrd6ly2pg86k1fh-wlroots-hyprland-2024-04-21_5c1d51c.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency wayland-server found: YES 1.22.0
       > Dependency libdrm found: NO found 2.4.118 but need: '>=2.4.120'
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency libdrm found: NO (tried pkgconfig and cmake)
       > Looking for a fallback subproject for the dependency libdrm
       >
       > meson.build:108:6: ERROR: Neither a subproject directory nor a libdrm.wrap file was found.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/7f2jj772a666gjg9wkrd6ly2pg86k1fh-wlroots-hyprland-2024-04-21_5c1d51c.drv'.
error: 1 dependencies of derivation '/nix/store/izf4yi06phwzsmy27z3r1vg42xrh93kx-hyprland-0.39.1+date=2024-04-25_ecf282d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qv1bmy5iqbr6vhg27sww89jlrdyx2wn4-hyprland-0.39.1+date=2024-04-25_ecf282d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wlr00dv1jc40iaajfr0ahh9ivvlqrnac-desktops.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yygwi7i01w6cxyw1dwr5p59gy2wlilmf-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6q83z7bq1ivykw7qyxwvk82s4r0sk7yh-xdg-desktop-portal-hyprland-1.3.1+date=2024-04-21_9ace6f9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8kjlhzrjav5g148dp767mzbq00dj6np-nixos-system-Simon-s-Tuxedo-InfinityBook-14-Gen8-23.11.20240422.b500489.drv' failed to build
```
