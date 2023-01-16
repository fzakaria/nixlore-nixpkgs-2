From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-epub-thumbnailer: init at 1.7
Date: Mon, 16 Jan 2023 20:17:49 +0000
Message-ID: <211138.rc1071558068@nixpkgs.nixlore.dev>
In-Reply-To: <211138.rc1071550884@nixpkgs.nixlore.dev>
References: <211138@nixpkgs.nixlore.dev> <211138.rc1071550884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211138#discussion_r1071558068
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-epub-thumbnailer/default.nix b/pkgs/desktops/gnome/misc/gnome-epub-thumbnailer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/gnome-epub-thumbnailer/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "sha256-S7Ah++RCgNuY3xTBH6XkMgsWe4GpG9e6WGvqDE+il1I=";
> +  };
> +
> +  nativeBuildInputs = [
> +    libxml2

Followed the lead of gnome-tweaks. Unsure if this was the correct approach.

https://github.com/NixOS/nixpkgs/blob/4db165bd2f32e1d346dee3bcd1fe583189e45613/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix#L36
