From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sat, 18 Feb 2023 03:02:07 +0000
Message-ID: <216782.rc1110534326@nixpkgs.nixlore.dev>
In-Reply-To: <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1110534326
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      PaperJam is a program for transforming PDF files. It can re-arrange
> +      pages, scale and rotate them, put multiple pages on a single sheet, draw
> +      cropmarks, and many other tricks.
> +    '';
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ vojta001 ];

```suggestion
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ vojta001 ];
    platforms = lib.platforms.all;
```
