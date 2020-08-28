From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psftools: init at 1.0.13
Date: Fri, 28 Aug 2020 15:32:10 +0000
Message-ID: <95794.rc479380331@nixpkgs.nixlore.dev>
In-Reply-To: <95794.rc474420564@nixpkgs.nixlore.dev>
References: <95794@nixpkgs.nixlore.dev> <95794.rc474420564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95794#discussion_r479380331
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/psftools/default.nix b/pkgs/os-specific/linux/psftools/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +      The PSFTOOLS are designed to manipulate fixed-width bitmap fonts,
> +      such as DOS or Linux console fonts. Both the PSF1 (8 pixels wide)
> +      and PSF2 (any width) formats are supported; the default output
> +      format is PSF2.
> +    '';
> +    platforms = platforms.linux;
> +    licenses = licenses.gpl2Plus;
> +    maintainers = [ kaction ];

Fixed.
