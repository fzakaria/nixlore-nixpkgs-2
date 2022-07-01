From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 04:08:58 +0000
Message-ID: <179732.rc911599097@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc911473716@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc911473716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911599097
X-GitHub-Login: AndersonTorres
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

Maybe https://fontlibrary.org/en/font/u001  should serve?
