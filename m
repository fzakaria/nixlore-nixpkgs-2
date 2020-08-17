From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 16:04:36 +0000
Message-ID: <95596.rc471582269@nixpkgs.nixlore.dev>
In-Reply-To: <95596.rc471558972@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.rc471558972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471582269
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchgit, fcft, freetype, pixman, libxkbcommon, fontconfig, wayland
> +, meson, ninja, ncurses, scdoc, tllist, wayland-protocols, pkg-config
> +}:

For my taste these just convert horizontal space into vertical space without a real benefit to readability. I reduced horizontal space somewhat and split the inputs by category more obviously.
