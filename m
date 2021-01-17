From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Sun, 17 Jan 2021 02:24:44 +0000
Message-ID: <109585.rc559066548@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r559066548
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  dontDropIconThemeCache = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Gruvbox icons for GTK based desktop environments";
> +    homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +    manitainers = [ maintainers.nomisiv ];

You need to add yourself as a maintainer in the [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/c44acaaceb04ab149b805656eeffcdf2acf939e6/maintainers/maintainer-list.nix) file for this to work.

Please do so in a separate commit (`maintainers: add nomisiv`).
