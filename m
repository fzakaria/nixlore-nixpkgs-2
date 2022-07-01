From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 03:41:47 +0000
Message-ID: <179732.rc911590899@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc911473716@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc911473716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911590899
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cp u001con-bol.ttf $TTF/U001Condensed-Bold.ttf
> +    cp u001con-bolita.ttf $TTF/U001Condensed-BoldItalic.ttf
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Univers-like typeface that comes with GhostPDL made by URW++";

See other comments about why I omitted the homepage... unless you have a better idea, I don't believe this is a very good homepage considering that the Aladdin license info is missing and it's sort of an anyone-can-upload place.
