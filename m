From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Mon, 18 Jan 2021 19:05:42 +0000
Message-ID: <109585.rc559753648@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r559753648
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

```suggestion
    maintainers = [ maintainers.nomisiv ];
```
