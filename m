From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspelling: init at unstable-2023-07-17
Date: Wed, 19 Jul 2023 17:56:00 +0000
Message-ID: <244380.rc1268447789@nixpkgs.nixlore.dev>
In-Reply-To: <244380.rc1268440096@nixpkgs.nixlore.dev>
References: <244380@nixpkgs.nixlore.dev> <244380.rc1268440096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244380#discussion_r1268447789
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspelling/default.nix b/pkgs/development/libraries/libspelling/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    gtk4
> +    gtksourceview5
> +    enchant
> +    icu
> +    gobject-introspection

Ah you are right, it is used by a `gnome.generate_gir`
