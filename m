From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 16:11:51 +0000
Message-ID: <95596.rc471586770@nixpkgs.nixlore.dev>
In-Reply-To: <95596.rc471582122@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.rc471582122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471586770
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchgit
> +, fcft, freetype, pixman, libxkbcommon, fontconfig, wayland
> +, meson, ninja, ncurses, scdoc, tllist, wayland-protocols, pkg-config

I don't expect the dependencies to change that much that the indicator of githubs diff rendering what was added and removed in the line wouldn't be good enough for reviewing. Also this is the way arguments and buildInputs are generally formatted in nixpkgs so I'd opt for a similar style generally.
