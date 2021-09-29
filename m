From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Wed, 29 Sep 2021 21:45:29 +0000
Message-ID: <139144.rc718907693@nixpkgs.nixlore.dev>
In-Reply-To: <139144.patch.8d4272fdf156@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.patch.8d4272fdf156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r718907693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
> @@ -0,0 +1,102 @@
> [...]
> +, gnome
> +, libsysprof-capture
> +, sqlite
> +, glib-networking
> +, gobject-introspection
> +, withIntrospection ? stdenv.buildPlatform == stdenv.hostPlatform
> +, vala
> +, withVala ? stdenv.buildPlatform == stdenv.hostPlatform

Shouldn't this be one input called crossCompile or similar?
