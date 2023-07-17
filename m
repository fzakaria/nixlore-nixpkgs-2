From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: init at unstable-2023-06-01
Date: Mon, 17 Jul 2023 10:41:01 +0000
Message-ID: <243950.rc1265170461@nixpkgs.nixlore.dev>
In-Reply-To: <243950.rc1265166955@nixpkgs.nixlore.dev>
References: <243950@nixpkgs.nixlore.dev> <243950.rc1265166955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243950#discussion_r1265170461
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix b/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch2, cmake, extra-cmake-modules
> +, libGL, wayland, wayland-protocols, libxkbcommon, libdecor
> +}:

I wasn't able to test libdecor yet, as my WM (Sway) has SSDs
