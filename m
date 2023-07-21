From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.27-14840-842edbcbe -> 0.0.28-15372-38a5313ed
Date: Fri, 21 Jul 2023 16:49:47 +0000
Message-ID: <244501.rc1270886426@nixpkgs.nixlore.dev>
In-Reply-To: <244501.patch.be13164faf1e@nixpkgs.nixlore.dev>
References: <244501@nixpkgs.nixlore.dev> <244501.patch.be13164faf1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244501#discussion_r1270886426
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
> @@ -1,24 +1,16 @@
>  { lib, stdenv, fetchFromGitHub, wrapQtAppsHook, cmake, pkg-config, git
> -, qtbase, qtquickcontrols, qtmultimedia, openal, glew, vulkan-headers, vulkan-loader, libpng
> -, ffmpeg, libevdev, libusb1, zlib, curl, wolfssl, python3, pugixml, faudio, flatbuffers
> -, sdl2Support ? true, SDL2
> -, cubebSupport ? true, cubeb
> +, qtbase, qtquickcontrols, qtmultimedia, openal, glew, vulkan-headers, vulkan-loader, libpng, libSM

One per line.
