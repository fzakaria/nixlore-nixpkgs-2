From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 20:53:45 +0000
Message-ID: <108562.rc561296494@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.df13f1683769@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.df13f1683769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561296494
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/fits/default.nix b/pkgs/development/octave-modules/fits/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://octave.sourceforge.io/fits/index.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ KarlJoad ];
> +    description = "Functions for reading, and writing FITS (Flexible Image Transport System) files using cfitsio";
> +    # Marked this way until KarlJoad gets cfitsio as a runtime dependency.

Can you explain further what do you mean exactly with this comment? I might have missed something you talked about in previous reviews :).
