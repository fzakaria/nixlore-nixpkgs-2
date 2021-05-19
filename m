From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-qt: 1.1.4 -> 1.3.0
Date: Wed, 19 May 2021 10:39:07 +0000
Message-ID: <123629.rc635118546@nixpkgs.nixlore.dev>
In-Reply-To: <123629.patch.dce2a7a763dc@nixpkgs.nixlore.dev>
References: <123629@nixpkgs.nixlore.dev> <123629.patch.dce2a7a763dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123629#discussion_r635118546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
> @@ -1,14 +1,24 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, nix-update-script
> +, cmake
> +, ninja
> +, qtbase
> +, qt5
> +, xorg ? stdenv.isLinux

This sets a default value to a boolean. Not necessary.
