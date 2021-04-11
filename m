From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Sun, 11 Apr 2021 10:43:29 +0000
Message-ID: <118660.rc611168028@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc611143274@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc611143274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r611168028
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    description = "Scalable PostScript Fonts for MetaFont";
> +    longDescription = ''
> +      mftrace is a small Python program that lets you trace a TeX bitmap
> +      font into a PFA or PFB font (A PostScript Type1 Scalable Font) or
> +      TTF (TrueType) font.
> +    '';
> +    homepage = "https://lilypond.org/mftrace/";
> +    license = with licenses; [ gpl2Only free ];

Good catch. For the record, texlive lists xdvi (the origin of the piece of code in mftrace) as "Free license not otherwise listed", but indeed the text matches MIT word for word except for "the authors". I didn't know that.
