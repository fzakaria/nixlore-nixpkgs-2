From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 16:04:21 +0000
Message-ID: <95596.rc471582122@nixpkgs.nixlore.dev>
In-Reply-To: <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471582122
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchgit
> +, fcft, freetype, pixman, libxkbcommon, fontconfig, wayland
> +, meson, ninja, ncurses, scdoc, tllist, wayland-protocols, pkg-config

You didn't split each of them to it's own line. It's only a personal style preference, but IMO it's much easier to review future diffs this way. Please consider applying my request.
