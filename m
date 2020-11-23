From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 12:44:12 +0000
Message-ID: <104658.rc528676689@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.5409030ea1a8@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.5409030ea1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528676689
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
> @@ -0,0 +1,46 @@
> [...]
> +, fetchurl
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +, fcitx5
> +, gobject-introspection
> +, libxkbcommon
> +, gtk2

It may be useful to set it to optional or split it to two packages like fcitx5-gtk{2,3}
since some of us don't want to use gtk2 ( gtk2 is already EOL, although some apps still use it...
