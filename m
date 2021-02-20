From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: init at 2.1.1
Date: Sat, 20 Feb 2021 23:12:53 +0000
Message-ID: <113825.rc579721671@nixpkgs.nixlore.dev>
In-Reply-To: <113825.rc579718943@nixpkgs.nixlore.dev>
References: <113825@nixpkgs.nixlore.dev> <113825.rc579718943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113825#discussion_r579721671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook
> +    gettext
> +    appstream-glib
> +    gobject-introspection

`gobject-introspection`? No, that's no longer needed… :grin:

I've created the derivation initially for an older version of `bottles`, which didn't work without `gobject-introspection` in both.
