From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sun, 15 Oct 2023 23:37:03 +0000
Message-ID: <216782.rc1359972455@nixpkgs.nixlore.dev>
In-Reply-To: <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1359972455
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    longDescription = ''
> +      PaperJam is a program for transforming PDF files. It can re-arrange
> +      pages, scale and rotate them, put multiple pages on a single sheet, draw
> +      cropmarks, and many other tricks.
> +    '';
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ vojta001 ];
> +    platforms = lib.platforms.all;

It is not building on Darwin. The OfBorg logs accuse the lack of iconv.
