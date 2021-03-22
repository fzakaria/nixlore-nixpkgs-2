From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 22 Mar 2021 00:16:10 +0000
Message-ID: <108414.rc598362732@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc598357209@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc598357209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r598362732
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
> @@ -0,0 +1,42 @@
> [...]
> +    uuid,
> +    name,
> +    pname,
> +    description,
> +    # extensions.gnome.org extension URL
> +    link,
> +    version,
> +    sha256,

I thought it was a work-around for not having trailing commas in nix, so that the diff is cleaner when adding lines at the end. Is this still a thing, now that we have trailing commas? Or are we simply keeping up with that style for consistency?
