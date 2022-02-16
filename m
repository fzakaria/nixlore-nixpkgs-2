From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Wed, 16 Feb 2022 14:42:53 +0000
Message-ID: <159212.rc808060182@nixpkgs.nixlore.dev>
In-Reply-To: <159212.rc806165067@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.rc806165067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r808060182
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, gcc, qt515, zlib, libGL, libGLU, openssl, libssh, xorg, wrapQtAppsHook, qtbase}:

It is the recommended version from the developers
