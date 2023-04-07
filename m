From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: fix cross compilation
Date: Fri, 07 Apr 2023 04:06:38 +0000
Message-ID: <224901.rc1160420080@nixpkgs.nixlore.dev>
In-Reply-To: <224901.patch.9600a18dc2d9@nixpkgs.nixlore.dev>
References: <224901@nixpkgs.nixlore.dev> <224901.patch.9600a18dc2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224901#discussion_r1160420080
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
> @@ -1,4 +1,5 @@
>  { lib, stdenv, fetchurl, meson, ninja, pkg-config, check, dbus, xvfb-run, glib, gtk, gettext, libiconv, json_c, libintl
> +, python3Packages # for pkgconfig

Unused
