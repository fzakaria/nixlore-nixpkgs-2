From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 24 Jul 2021 20:01:25 +0000
Message-ID: <130380.c886104820@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886104820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding cmake, see cmake-meson explanation in nixpkgs-hammering.

I am away from computer for the next two weeks so cannot do much of a
review.

On Sat, 24 Jul 2021, 04:01 davidak, ***@***.***> wrote:

> Run-time dependency granite found: YES 6.1.0
> Run-time dependency libhandy-1 found: YES 1.2.3
> Run-time dependency liblightdm-gobject-1 found: YES 1.30.0
> Message: Path to gnome-settings-daemon: /nix/store/a820qv2i52ahnik96h5n4223idyppkb9-gnome-settings-daemon-3.36.1/libexec/
> Configuring config.vala using configuration
> Run-time dependency gio-2.0 found: YES 2.68.3
> Run-time dependency gio-unix-2.0 found: YES 2.68.3
> Run-time dependency gmodule-2.0 found: YES 2.68.3
> Dependency gtk+-3.0 found: YES 3.24.27 (cached)
> Run-time dependency gdk-x11-3.0 found: YES 3.24.27
> Run-time dependency gee-0.8 found: YES 0.20.4
> Library m found: YES
> created 21840 symlinks in user environment
> Run-time dependency libmutter-6 found: YES 3.36.9
> Dependency libmutter-6 found: YES 3.36.9 (cached)
> Run-time dependency mutter-cogl-6 found: YES 3.36.9
> Run-time dependency mutter-cogl-pango-6 found: YES 3.36.9
> Run-time dependency mutter-cogl-path-6 found: YES 3.36.9
> gtk-update-icon-cache: Cache file created successfully.
> gtk-update-icon-cache: Cache file created successfully.
> Run-time dependency mutter-clutter-6 found: YES 3.36.9
> Did not find CMake 'cmake'
> Found CMake: NO
> Run-time dependency libmutter-7 found: NO (tried pkgconfig and cmake)
> Configuring io.elementary.greeter.desktop.in using configuration
> Program desktop-file-validate found: YES (/nix/store/44myfc1nk45p17jxx9phinnj2199rxhl-desktop-file-utils-0.24/bin/desktop-file-validate)
> Program vapigen found: YES (/nix/store/xflvnqnyanpy0ra37azf569i7rcyxh3d-vala-0.52.4/bin/vapigen)
> Build targets in project: 18
>
> should these 2 issues get fixed or is it expected?
> is cmake not needed when there is meson and ninja?
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-885985311>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY77NPB6RV35TUU3OFDTZINH5ANCNFSM5AP2UZYQ>
> .
>
