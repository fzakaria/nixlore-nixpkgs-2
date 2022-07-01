From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 03:33:01 +0000
Message-ID: <179732.rc911588176@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc911479839@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc911479839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911588176
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cp u001con-bolita.ttf $TTF/U001Condensed-BoldItalic.ttf
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Univers-like typeface that comes with GhostPDL made by URW++";
> +    license = licenses.aladdin;

https://fontlibrary.org/en/font/u001 

Shows Aladdin but is only the Condensed fonts (it's also the page referenced in the Wikipedia article)

https://en.wikipedia.org/wiki/Univers#URW_Classic_Sans

The Wikipedia section mentions it's a part of GhostPDL.

https://en.wikipedia.org/wiki/Ghostscript#Free_fonts

Shows U001 under the list of fonts under AFPL
