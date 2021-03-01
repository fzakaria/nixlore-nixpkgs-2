From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit-qt-1: 0.112 -> 0.113 and drop the old qt4 version
Date: Mon, 01 Mar 2021 09:50:06 +0000
Message-ID: <114726.rc584573917@nixpkgs.nixlore.dev>
In-Reply-To: <114726.rc584483850@nixpkgs.nixlore.dev>
References: <114726@nixpkgs.nixlore.dev> <114726.rc584483850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114726#discussion_r584573917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit-qt-1/default.nix b/pkgs/development/libraries/polkit-qt-1/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, cmake
> +, pkg-config
> +, polkit
> +, glib
> +, pcre
> +, libselinux
> +, libsepol
> +, utillinux

ofborg and hydra do not allow using aliases and utillinux is an alias to util-linux. Same with pkgconfig and pkg-config.
