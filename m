From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.customize-ibus: init at 78
Date: Thu, 18 Nov 2021 13:13:23 +0000
Message-ID: <146353.rc752228028@nixpkgs.nixlore.dev>
In-Reply-To: <146353.rc752223672@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev> <146353.rc752223672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353#discussion_r752228028
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:

Yes, `ibus` is a pure run time dependency and it doesn't need to be used when building.
