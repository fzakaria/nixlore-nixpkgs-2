From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.customize-ibus: init at 78
Date: Thu, 18 Nov 2021 13:08:38 +0000
Message-ID: <146353.rc752223672@nixpkgs.nixlore.dev>
In-Reply-To: <146353.patch.07f28c5918a7@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev> <146353.patch.07f28c5918a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353#discussion_r752223672
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:

You say that the package depends on `ibus` and I see you adding the build input here, but that variable is actually never used in the package. If you say that the package works for you and that it works, could it be that `ibus` is a pure run time dependency and you simply need to have it in PATH?
