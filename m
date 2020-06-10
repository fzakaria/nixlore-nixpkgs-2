From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 19:43:43 +0000
Message-ID: <90051.rc438366558@nixpkgs.nixlore.dev>
In-Reply-To: <90051.rc438152718@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.rc438152718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438366558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hamster-time-tracker/default.nix b/pkgs/applications/misc/hamster-time-tracker/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [
> +    python3Packages.setuptools
> +    wrapGAppsHook
> +    glib
> +    gobject-introspection
> +    pango
> +    gdk-pixbuf
> +    atk

Weird. Either way, they should go to `buildInputs` as runtime dependencies.
